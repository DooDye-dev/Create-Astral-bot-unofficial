const fs = require('node:fs/promises');
const path = require('node:path');

const version = '1.18.2';
const outputDirectory = path.resolve('output/item-icons-512');
const langUrl = `https://assets.mcasset.cloud/${version}/assets/minecraft/lang/en_us.json`;
const fragileIdsFile = path.resolve('.github/fragile-ids.txt');

const DEFAULT_QUERY_INTERVAL_MS = 2000;
const DEFAULT_UPLOAD_INTERVAL_MS = 2000;
const DEFAULT_MAX_RETRIES = 3;
const DEFAULT_RETRY_BASE_MS = 30000;
const DEFAULT_RETRY_MAX_MS = 120000;
const MAXLAG_SECONDS = 5;
const MAX_PASSES = 3;
const TEST_SEND_LIMIT = 30;

function titleCase(value) {
  return value
    .split('_')
    .map(part => part.charAt(0).toUpperCase() + part.slice(1))
    .join(' ');
}

function getWikiFilename(id, lang) {
  const suffix = ' - Minecraft.png';
  if (id.startsWith('music_disc_')) {
    return `Music Disc ${titleCase(id.slice('music_disc_'.length))}${suffix}`;
  }
  if (id.endsWith('_banner_pattern')) {
    const prefix = id.slice(0, -'_banner_pattern'.length);
    return `${titleCase(prefix)} Banner Pattern${suffix}`;
  }

  const itemKey = `item.minecraft.${id}`;
  const blockKey = `block.minecraft.${id}`;
  const name = lang[itemKey] || lang[blockKey];
  if (name) {
    if (name === '.' || name === '..' || /[\\/#<>\[\]{}|]/.test(name)) {
      throw new Error(`Nom de fichier invalide pour ${id}: ${name}`);
    }
    return `${name}${suffix}`;
  }
  return `${titleCase(id)}${suffix}`;
}

function sleep(milliseconds) {
  return new Promise(resolve => setTimeout(resolve, milliseconds));
}

function envInteger(name, fallback, minimum = 0) {
  const raw = process.env[name];
  if (raw === undefined || raw === '') return fallback;
  const value = Number(raw);
  if (!Number.isInteger(value) || value < minimum) {
    throw new Error(`${name} doit être un entier supérieur ou égal à ${minimum}`);
  }
  return value;
}

function envBoolean(name) {
  const raw = process.env[name];
  return raw === '1' || raw === 'true';
}

function parseRetryAfter(value) {
  if (!value) return null;
  const seconds = Number(value);
  if (Number.isFinite(seconds)) return Math.max(0, seconds * 1000);
  const date = Date.parse(value);
  if (!Number.isNaN(date)) return Math.max(0, date - Date.now());
  return null;
}

function canonicalFileName(title) {
  const value = String(title || '').trim();
  const separator = value.indexOf(':');
  const withoutNamespace = separator === -1 ? value : value.slice(separator + 1);
  const normalized = withoutNamespace.replace(/_/g, ' ').trim();
  return normalized.charAt(0).toUpperCase() + normalized.slice(1);
}

class WikiApiError extends Error {
  constructor(message, code, status = null, retryAfterMs = null, details = null) {
    super(message);
    this.name = 'WikiApiError';
    this.code = code;
    this.status = status;
    this.retryAfterMs = retryAfterMs;
    this.details = details;
  }
}

class WikiClient {
  constructor(apiUrl, username, password) {
    this.apiUrl = apiUrl;
    this.username = username;
    this.password = password;
    this.cookies = new Map();
    this.csrfToken = null;
    this.queryIntervalMs = envInteger('WIKI_QUERY_INTERVAL_MS', DEFAULT_QUERY_INTERVAL_MS);
    this.uploadIntervalMs = envInteger('WIKI_UPLOAD_INTERVAL_MS', DEFAULT_UPLOAD_INTERVAL_MS);
    this.maxRetries = envInteger('WIKI_MAX_RETRIES', DEFAULT_MAX_RETRIES);
    this.retryBaseMs = envInteger('WIKI_RETRY_BASE_MS', DEFAULT_RETRY_BASE_MS);
    this.retryMaxMs = envInteger('WIKI_RETRY_MAX_MS', DEFAULT_RETRY_MAX_MS);
    this.dryRun = envBoolean('WIKI_DRY_RUN');
    this.lastQueryAt = 0;
    this.lastUploadAt = 0;
    this.requestQueue = Promise.resolve();
    this.rateLimits = null;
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

  async waitForSlot(isUpload) {
    const interval = isUpload ? this.uploadIntervalMs : this.queryIntervalMs;
    const lastAt = isUpload ? this.lastUploadAt : this.lastQueryAt;
    const elapsed = Date.now() - lastAt;
    const wait = Math.max(0, interval - elapsed);
    if (wait > 0) {
      console.log(`Attente de ${Math.ceil(wait / 1000)}s avant la prochaine requête ${isUpload ? 'upload' : 'lecture'}...`);
      await sleep(wait);
    }
    if (isUpload) {
      this.lastUploadAt = Date.now();
    } else {
      this.lastQueryAt = Date.now();
    }
  }

  async sendRequest(params, options) {
    const isUpload = options.createFormData !== undefined;
    const headers = { 'User-Agent': 'CreateAstralItemIconBot/1.0 (https://github.com/DooDye-dev/Create-Astral-bot-unofficial)' };
    if (this.cookies.size > 0) {
      headers.Cookie = [...this.cookies]
        .map(([name, value]) => `${name}=${value}`)
        .join('; ');
    }

    let body;
    if (options.createFormData) {
      body = await options.createFormData();
    } else {
      const paramsWithMaxlag = { ...params, maxlag: String(MAXLAG_SECONDS) };
      body = new URLSearchParams(paramsWithMaxlag);
      headers['Content-Type'] = 'application/x-www-form-urlencoded';
    }

    await this.waitForSlot(isUpload);
    const response = await fetch(this.apiUrl, { method: 'POST', headers, body });
    this.updateCookies(response);
    const text = await response.text();
    let result = null;
    let invalidJson = false;
    try {
      result = JSON.parse(text);
    } catch {
      invalidJson = true;
    }

    const apiError = result?.error;
    const retryAfterMs = parseRetryAfter(response.headers.get('retry-after'));
    if (response.status === 429 || apiError?.code === 'ratelimited') {
      const detail = apiError?.info ? `: ${apiError.info}` : '';
      throw new WikiApiError(`Rate limit Fandom${detail}`, 'ratelimited', response.status, retryAfterMs);
    }
    if (apiError?.code === 'maxlag') {
      throw new WikiApiError(`Serveur wiki occupé (maxlag): ${apiError.info}`, 'maxlag', response.status, retryAfterMs);
    }
    if (apiError) {
      throw new WikiApiError(
        `API wiki ${apiError.code}: ${apiError.info}`,
        apiError.code,
        response.status,
        retryAfterMs
      );
    }
    if (!response.ok) {
      throw new WikiApiError(
        `API wiki HTTP ${response.status}`,
        `http-${response.status}`,
        response.status,
        retryAfterMs
      );
    }
    if (invalidJson) {
      throw new Error(`Réponse API wiki invalide (HTTP ${response.status})`);
    }
    return result;
  }

  async request(params = {}, options = {}) {
    const execute = async () => {
      let retries = 0;
      while (true) {
        try {
          return await this.sendRequest(params, options);
        } catch (error) {
          const retryable = error.code === 'ratelimited' || error.status === 429 || error.code === 'maxlag';
          if (!retryable || retries >= this.maxRetries) throw error;
          const backoff = Math.min(this.retryMaxMs, this.retryBaseMs * (2 ** retries));
          const delay = Math.max(backoff, error.retryAfterMs || 0);
          retries += 1;
          console.warn(`Rate limit Fandom : nouvelle tentative ${retries}/${this.maxRetries} dans ${Math.ceil(delay / 1000)} s`);
          await sleep(delay);
        }
      }
    };

    const result = this.requestQueue.then(execute, execute);
    this.requestQueue = result.catch(() => {});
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

  async checkRateLimits() {
    try {
      const response = await this.request({
        action: 'query',
        meta: 'userinfo',
        uiprop: 'ratelimits',
        format: 'json',
      });
      const limits = response.query?.userinfo?.ratelimits;
      if (limits) {
        this.rateLimits = limits;
        console.log('Rate limits du compte wiki:');
        for (const [action, limit] of Object.entries(limits)) {
          console.log(`  ${action}: ${JSON.stringify(limit)}`);
        }
      }
    } catch (error) {
      console.warn(`Impossible de récupérer les rate limits: ${error.message}`);
    }
  }

  async findExistingFiles(entries) {
    const existing = new Set();
    for (let start = 0; start < entries.length; start += 50) {
      const batch = entries.slice(start, start + 50);
      const response = await this.request({
        action: 'query',
        format: 'json',
        formatversion: '2',
        prop: 'imageinfo',
        titles: batch.map(entry => `File:${entry.filename}`).join('|'),
      });
      const pageData = response.query?.pages;
      const pages = Array.isArray(pageData) ? pageData : Object.values(pageData || {});
      const seen = new Set();
      for (const page of pages) {
        const filename = canonicalFileName(page.title);
        const isMissing = Object.prototype.hasOwnProperty.call(page, 'missing');
        const isInvalid = Object.prototype.hasOwnProperty.call(page, 'invalid');
        seen.add(filename);
        if (!isMissing && !isInvalid) existing.add(filename);
      }
      for (const entry of batch) {
        if (!seen.has(canonicalFileName(entry.filename))) {
          throw new Error(`Réponse de vérification incomplète pour ${entry.filename}`);
        }
      }
    }
    return existing;
  }

  async deleteOldFile(entry) {
    if (this.dryRun) return;
    const oldFilename = entry.filename.replace(' - Minecraft.png', '.png');
    if (oldFilename === entry.filename) return;
    try {
      const checkResponse = await this.request({
        action: 'query',
        format: 'json',
        formatversion: '2',
        prop: 'imageinfo',
        titles: `File:${oldFilename}`,
      });
      const pages = checkResponse.query?.pages;
      const page = Array.isArray(pages) ? pages[0] : Object.values(pages || {})[0];
      const exists = page && !Object.prototype.hasOwnProperty.call(page, 'missing') && !Object.prototype.hasOwnProperty.call(page, 'invalid');
      if (!exists) return;
      console.log(`Suppression ancien fichier: File:${oldFilename}`);
      await this.request({
        action: 'delete',
        format: 'json',
        title: `File:${oldFilename}`,
        reason: `Remplacé par ${entry.filename}`,
        token: this.csrfToken,
      });
    } catch (error) {
      console.warn(`Impossible de supprimer ${oldFilename}: ${error.message}`);
    }
  }

  async upload(entry) {
    if (this.dryRun) {
      console.log(`[DRY-RUN] Simulation upload: File:${entry.filename}`);
      return { skipped: true };
    }
    await this.deleteOldFile(entry);
    const isBannerPattern = entry.id.endsWith('_banner_pattern');
    const isWaxedCopper = entry.id.includes('waxed_') && entry.id.includes('copper');
    const isStoneVariant = entry.id === 'stone' || entry.id === 'stone_bricks';
    const isInfested = entry.id.startsWith('infested_');
    const isOtherDuplicate = 
      entry.id === 'mossy_stone_bricks' ||
      entry.id === 'oxidized_cut_copper_slab' ||
      entry.id === 'petrified_oak_slab' ||
      entry.id.startsWith('weathered_');
    const needsIgnoreWarnings = isBannerPattern || isWaxedCopper || isStoneVariant || isInfested || isOtherDuplicate;
    const response = await this.request({}, {
      createFormData: async () => {
        const form = new FormData();
        form.append('action', 'upload');
        form.append('format', 'json');
        form.append('filename', entry.filename);
        form.append('comment', `Icone Minecraft ${version} - ${entry.id}`);
        form.append('token', this.csrfToken);
        if (needsIgnoreWarnings) {
          form.append('ignorewarnings', '1');
        }
        form.append(
          'file',
          new Blob([await fs.readFile(entry.filePath)], { type: 'image/png' }),
          entry.filename
        );
        return form;
      },
    });
    if (response.upload?.result !== 'Success') {
      const warnings = response.upload?.warnings || {};
      const warningCodes = Object.keys(warnings);
      const warningDetails = warningCodes.map(code => `${code}: ${warnings[code]}`);
      const isExisting = warningCodes.includes('exists') || warningCodes.includes('nochange');
      const isDuplicate = warningCodes.includes('duplicate');
      let code;
      if (isExisting) {
        code = 'fileexists-forbidden';
      } else if (isDuplicate) {
        code = 'duplicate';
      } else {
        code = response.upload?.error?.code || warningCodes[0] || response.upload?.result || 'upload_failed';
      }
      const reason = response.upload?.message ||
        (warningDetails.length > 0 ? warningDetails.join('; ') : response.upload?.result) ||
        'réponse invalide';
      throw new WikiApiError(reason, code, null, null, { warnings, result: response.upload?.result });
    }
    return { skipped: false };
  }
}

async function uploadPass(client, entries, passNumber) {
  const uploaded = [];
  const failures = [];
  const existing = [];
  const notAttempted = [];

  console.log(`\n=== PASSE ${passNumber}/${MAX_PASSES} : ${entries.length} fichier(s) ===`);
  for (let index = 0; index < entries.length; index += 1) {
    const entry = entries[index];
    try {
      const result = await client.upload(entry);
      if (result.skipped) {
        uploaded.push(entry.filename);
        console.log(`[DRY-RUN] File:${entry.filename}`);
      } else {
        uploaded.push(entry.filename);
        console.log(`Envoyé: File:${entry.filename}`);
      }
    } catch (error) {
      const message = error instanceof Error ? error.message : String(error);
      if (['fileexists-forbidden', 'fileexists', 'exists'].includes(error.code)) {
        existing.push(entry.filename);
        console.log(`Ignoré (existe déjà): File:${entry.filename}`);
        continue;
      }
      if (error.code === 'duplicate') {
        existing.push(entry.filename);
        console.log(`Ignoré (doublon): File:${entry.filename} — ${message}`);
        continue;
      }
      failures.push({ id: entry.id, filename: entry.filename, error: message, code: error.code });
      console.error(`Échec pour File:${entry.filename}: ${message}`);
      if (error.details?.warnings) {
        console.error(`  Warnings: ${JSON.stringify(error.details.warnings)}`);
      }
      if (error.code === 'ratelimited' || error.status === 429) {
        for (const remaining of entries.slice(index + 1)) {
          notAttempted.push(remaining.filename);
        }
        console.error('Arrêt des uploads restants à cause du rate limit Fandom');
        break;
      }
    }
  }
  return { uploaded, failures, existing, notAttempted };
}

async function main() {
  const apiUrl = process.env.WIKI_API_URL;
  const username = process.env.WIKI_USERNAME;
  const password = process.env.WIKI_PASSWORD;
  if (!apiUrl || !username || !password) {
    throw new Error('WIKI_API_URL, WIKI_USERNAME et WIKI_PASSWORD sont requis');
  }

  const testSend = envBoolean('WIKI_TEST_SEND');
  const fragileOnly = envBoolean('WIKI_FRAGILE_ONLY');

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

  let failedIds = null;
  if (fragileOnly) {
    try {
      const content = await fs.readFile(fragileIdsFile, 'utf8');
      failedIds = new Set(
        content.split('\n').map(line => line.trim()).filter(line => line.length > 0)
      );
      console.log(`Mode FRAGILE: ${failedIds.size} item(s) fragile(s)`);
    } catch {
      console.warn('Aucun fichier .github/fragile-ids.txt trouvé, tous les fichiers seront traités');
    }
  }

  const entries = [];
  const names = new Map();
  for (const id of manifest.items) {
    if (failedIds && !failedIds.has(id)) {
      continue;
    }
    const filename = getWikiFilename(id, lang);
    if (names.has(filename)) {
      console.warn(`Nom de fichier dupliqué: ${filename} (${names.get(filename)} et ${id}) — ignoré`);
      continue;
    }
    names.set(filename, id);
    entries.push({
      id,
      filename,
      filePath: path.join(outputDirectory, `${id}.png`),
    });
  }

  if (testSend) {
    entries.splice(TEST_SEND_LIMIT);
    console.log(`Mode TEST D'ENVOI: limité à ${TEST_SEND_LIMIT} fichiers`);
  }

  if (entries.length === 0) throw new Error('Aucun fichier à envoyer');
  for (const entry of entries) await fs.access(entry.filePath);

  const client = new WikiClient(apiUrl, username, password);
  if (client.dryRun) {
    console.log('Mode DRY-RUN activé: aucun upload réel ne sera effectué');
  }

  await client.login();
  await client.checkRateLimits();

  const existingFiles = await client.findExistingFiles(entries);
  let pendingEntries = [];
  const existing = [];
  for (const entry of entries) {
    if (existingFiles.has(canonicalFileName(entry.filename))) {
      existing.push(entry.filename);
    } else {
      pendingEntries.push(entry);
    }
  }

  const allUploaded = [];
  const allFailures = [];
  const allNotAttempted = [];

  if (pendingEntries.length > 0) {
    let currentEntries = pendingEntries;
    for (let pass = 1; pass <= MAX_PASSES && currentEntries.length > 0; pass += 1) {
      const result = await uploadPass(client, currentEntries, pass);
      allUploaded.push(...result.uploaded);
      allFailures.push(...result.failures);
      existing.push(...result.existing);
      allNotAttempted.push(...result.notAttempted);

      const retryable = result.failures.filter(f =>
        f.code !== 'fileexists-forbidden' &&
        f.code !== 'duplicate' &&
        f.code !== 'ratelimited'
      );
      if (retryable.length === 0 || pass === MAX_PASSES) {
        break;
      }
      currentEntries = entries.filter(e => retryable.some(f => f.filename === e.filename));
      console.log(`\n${retryable.length} fichier(s) à retry à la passe suivante`);
      await sleep(5000);
    }
  }

  const uploadManifest = {
    version,
    dryRun: client.dryRun,
    testSend,
    uploaded: allUploaded.length,
    failed: allFailures.length,
    existing: existing.length,
    notAttempted: allNotAttempted.length,
    items: allUploaded,
    existingItems: existing,
    notAttemptedItems: allNotAttempted,
    failures: allFailures,
    rateLimits: client.rateLimits,
  };
  await fs.writeFile(
    path.join(outputDirectory, 'wiki-upload-manifest.json'),
    `${JSON.stringify(uploadManifest, null, 2)}\n`
  );

  console.log(`\nEnvoi terminé: ${allUploaded.length} envoyé(s), ${existing.length} déjà présent(s)/doublon(s), ${allFailures.length} échec(s), ${allNotAttempted.length} non tenté(s)`);

  if (allFailures.length > 0) {
    console.log('\n=== ÉCHECS ===');
    for (const failure of allFailures) {
      console.log(`  ❌ File:${failure.filename} (${failure.id}) [${failure.code}]: ${failure.error}`);
    }
  }
  if (allNotAttempted.length > 0) {
    console.log(`\n=== NON TENTÉS (${allNotAttempted.length}) ===`);
    for (const filename of allNotAttempted.slice(0, 20)) {
      console.log(`  ⏭️  File:${filename}`);
    }
    if (allNotAttempted.length > 20) {
      console.log(`  ... et ${allNotAttempted.length - 20} autres`);
    }
  }

  if (allFailures.length > 0 || allNotAttempted.length > 0) {
    throw new Error(`${allFailures.length} échec(s) et ${allNotAttempted.length} fichier(s) non tenté(s)`);
  }
}

if (require.main === module) {
  main().catch(error => {
    console.error(error);
    process.exitCode = 1;
  });
}

module.exports = { getWikiFilename, WikiClient, canonicalFileName };
