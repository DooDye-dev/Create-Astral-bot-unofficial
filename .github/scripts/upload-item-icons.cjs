const fs = require('node:fs/promises');
const path = require('node:path');

const version = '1.18.2';
const outputDirectory = path.resolve('output/item-icons-512');
const langUrl = `https://assets.mcasset.cloud/${version}/assets/minecraft/lang/en_us.json`;
const WIKI_REQUEST_INTERVAL_MS = 2100;

const technicalModels = new Set([
  'amethyst_bud',
  'broken_elytra',
  'bundle_filled',
  'crossbow_arrow',
  'crossbow_firework',
  'fishing_rod_cast',
  'generated',
  'handheld',
  'handheld_rod',
  'shield_blocking',
  'spyglass_in_hand',
  'trident_in_hand',
  'trident_throwing',
]);

function titleCase(value) {
  return value
    .split('_')
    .map(part => part.charAt(0).toUpperCase() + part.slice(1))
    .join(' ');
}

function isTechnicalModel(id) {
  return technicalModels.has(id) ||
    /^bow_pulling_\d+$/.test(id) ||
    /^clock_\d+$/.test(id) ||
    /^compass_\d+$/.test(id) ||
    /^crossbow_pulling_\d+$/.test(id) ||
    /^light_\d+$/.test(id) ||
    /^template_/.test(id);
}

function getWikiFilename(id, lang) {
  if (id.startsWith('music_disc_')) {
    return `Music Disc ${titleCase(id.slice('music_disc_'.length))}.png`;
  }
  if (id.endsWith('_banner_pattern')) {
    const prefix = id.slice(0, -'_banner_pattern'.length);
    return `${titleCase(prefix)} Banner Pattern.png`;
  }

  const itemKey = `item.minecraft.${id}`;
  const blockKey = `block.minecraft.${id}`;
  const name = lang[itemKey] || lang[blockKey];
  if (!name) return null;
  if (name === '.' || name === '..' || /[\\/#<>\[\]{}|]/.test(name)) {
    throw new Error(`Nom de fichier invalide pour ${id}: ${name}`);
  }
  return `${name}.png`;
}

class WikiClient {
  constructor(apiUrl, username, password) {
    this.apiUrl = apiUrl;
    this.username = username;
    this.password = password;
    this.cookies = new Map();
    this.csrfToken = null;
  }

  updateCookies(response) {
    const setCookies = typeof response.headers.getSetCookie === 'function'
      ? response.headers.getSetCookie()
      : [];
    if (setCookies.length === 0) return;
    for (const cookie of setCookies) {
      const pair = cookie.split(';', 1)[0];
      const separator = pair.indexOf('=');
      if (separator > 0) {
        this.cookies.set(pair.slice(0, separator), pair.slice(separator + 1));
      }
    }
  }

  async request(params = {}, options = {}) {
    const headers = { 'User-Agent': 'CreateAstralItemIconBot/1.0' };
    if (this.cookies.size > 0) {
      headers.Cookie = [...this.cookies]
        .map(([name, value]) => `${name}=${value}`)
        .join('; ');
    }

    let body;
    if (options.formData) {
      body = options.formData;
    } else {
      body = new URLSearchParams(params);
      headers['Content-Type'] = 'application/x-www-form-urlencoded';
    }
    const elapsed = Date.now() - (this.lastRequestAt || 0);
    const wait = Math.max(0, WIKI_REQUEST_INTERVAL_MS - elapsed);

    if (wait > 0) {
      await new Promise(resolve => setTimeout(resolve, wait));
    }

    this.lastRequestAt = Date.now();
    const response = await fetch(this.apiUrl, { method: 'POST', headers, body });
    this.updateCookies(response);
    const text = await response.text();
    let result;
    try {
      result = JSON.parse(text);
    } catch {
      throw new Error(`Réponse API wiki invalide (HTTP ${response.status})`);
    }
    if (!response.ok) {
      throw new Error(`API wiki HTTP ${response.status}`);
    }
    if (result.error) {
      throw new Error(`API wiki ${result.error.code}: ${result.error.info}`);
    }
    return result;
  }

  async login() {
    const tokenResponse = await this.request({
      action: 'query',
      meta: 'tokens',
      type: 'login',
      format: 'json',
    });
    const loginToken = tokenResponse.query?.tokens?.logintoken;
    if (!loginToken) throw new Error('Jeton de connexion wiki absent');

    const loginResponse = await this.request({
      action: 'login',
      lgname: this.username,
      lgpassword: this.password,
      lgtoken: loginToken,
      format: 'json',
    });
    if (loginResponse.login?.result !== 'Success') {
      throw new Error(`Échec de connexion wiki: ${loginResponse.login?.reason || loginResponse.login?.result || 'réponse invalide'}`);
    }

    const csrfResponse = await this.request({
      action: 'query',
      meta: 'tokens',
      format: 'json',
    });
    const csrfToken = csrfResponse.query?.tokens?.csrftoken;
    if (!csrfToken || csrfToken === '+\\') {
      throw new Error('Jeton CSRF wiki absent');
    }
    this.csrfToken = csrfToken;
  }

  async upload(entry) {
    const form = new FormData();
    form.append('action', 'upload');
    form.append('format', 'json');
    form.append('filename', entry.filename);
    form.append('comment', `Icone Minecraft ${version} - ${entry.id}`);
    form.append('token', this.csrfToken);
    form.append(
      'file',
      new Blob([await fs.readFile(entry.filePath)], { type: 'image/png' }),
      entry.filename
    );

    const response = await this.request({}, { formData: form });
    if (response.upload?.result !== 'Success') {
      const reason = response.upload?.message || response.upload?.result || 'réponse invalide';
      throw new Error(reason);
    }
  }
}

async function main() {
  const apiUrl = process.env.WIKI_API_URL;
  const username = process.env.WIKI_USERNAME;
  const password = process.env.WIKI_PASSWORD;
  if (!apiUrl || !username || !password) {
    throw new Error('WIKI_API_URL, WIKI_USERNAME et WIKI_PASSWORD sont requis');
  }

  const manifest = JSON.parse(
    await fs.readFile(path.join(outputDirectory, 'manifest.json'), 'utf8')
  );
  if (!Array.isArray(manifest.items)) {
    throw new Error('manifest.json ne contient pas de liste items');
  }

  const langResponse = await fetch(langUrl);
  if (!langResponse.ok) {
    throw new Error(`Impossible de récupérer les noms des items: HTTP ${langResponse.status}`);
  }
  const lang = await langResponse.json();

  const entries = [];
  const skipped = [];
  const names = new Map();
  for (const id of manifest.items) {
    const filename = getWikiFilename(id, lang);
    if (!filename) {
      if (isTechnicalModel(id)) {
        skipped.push(id);
        continue;
      }
      throw new Error(`Aucun nom affiché trouvé pour ${id}`);
    }
    if (names.has(filename)) {
      throw new Error(`Nom de fichier dupliqué: ${filename} (${names.get(filename)} et ${id})`);
    }
    names.set(filename, id);
    entries.push({
      id,
      filename,
      filePath: path.join(outputDirectory, `${id}.png`),
    });
  }

  if (entries.length === 0) throw new Error('Aucun fichier à envoyer');
  for (const entry of entries) await fs.access(entry.filePath);

  const client = new WikiClient(apiUrl, username, password);
  await client.login();

  const uploaded = [];
  const failures = [];
  for (const entry of entries) {
    try {
      await client.upload(entry);
      uploaded.push(entry.filename);
      console.log(`Envoyé: File:${entry.filename}`);
    } catch (error) {
      const message = error instanceof Error ? error.message : String(error);
      failures.push({ id: entry.id, filename: entry.filename, error: message });
      console.error(`Échec pour File:${entry.filename}: ${message}`);
    }
  }

  const uploadManifest = {
    version,
    uploaded: uploaded.length,
    failed: failures.length,
    skipped: skipped.length,
    items: uploaded,
    failures,
    skippedItems: skipped,
  };
  await fs.writeFile(
    path.join(outputDirectory, 'wiki-upload-manifest.json'),
    `${JSON.stringify(uploadManifest, null, 2)}\n`
  );

  console.log(`Envoi terminé: ${uploaded.length} réussi(s), ${failures.length} échec(s), ${skipped.length} modèle(s) technique(s) ignoré(s)`);
  if (failures.length > 0) {
    throw new Error(`${failures.length} fichier(s) n'ont pas pu être envoyés`);
  }
}

if (require.main === module) {
  main().catch(error => {
    console.error(error);
    process.exitCode = 1;
  });
}

module.exports = { getWikiFilename, isTechnicalModel };
