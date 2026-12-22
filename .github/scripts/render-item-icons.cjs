const { chromium } = require('playwright');
const { PNG } = require('pngjs');
const fs = require('node:fs/promises');
const path = require('node:path');

const version = '1.18.2';
const size = 512;
const outputDirectory = path.resolve('output/item-icons-512');
const listUrl = `https://assets.mcasset.cloud/${version}/assets/minecraft/models/item/_list.json`;
const failedIdsFile = path.resolve('.github/failed-ids.txt');
const colorsFile = path.resolve('.github/spawn-egg-colors.json');
const baseTextureUrl = `https://assets.mcasset.cloud/${version}/assets/minecraft/textures/item/spawn_egg.png`;
const overlayTextureUrl = `https://assets.mcasset.cloud/${version}/assets/minecraft/textures/item/spawn_egg_overlay.png`;

function selectedItemIds(list) {
  if (process.env.RETRY_FAILED === '1' || process.env.RETRY_FAILED === 'true') {
    try {
      const content = require('node:fs').readFileSync(failedIdsFile, 'utf8');
      const ids = content.split('\n').map(line => line.trim()).filter(line => line.length > 0);
      if (ids.length > 0) {
        console.log(`Mode RETRY: rendu de ${ids.length} item(s) en échec précédemment`);
        return ids;
      }
    } catch {
      console.warn('Aucun .github/failed-ids.txt trouvé, rendu de tous les items');
    }
  }
  const files = Array.isArray(list.files) ? list.files : [];
  const ids = files
    .filter(file => typeof file === 'string' && file.endsWith('.json'))
    .map(file => file.slice(0, -5))
    .filter(id => id && id !== 'air')
    .sort();
  const filter = (process.env.ITEM_FILTER || '').trim().toLowerCase();
  const filtered = filter
    ? ids.filter(id => id.toLowerCase().includes(filter))
    : ids;
  const limitValue = (process.env.ITEM_LIMIT || '').trim();
  if (!limitValue) return filtered;
  const limit = Number(limitValue);
  if (!Number.isInteger(limit) || limit < 1) {
    throw new Error('ITEM_LIMIT doit être un entier positif');
  }
  return filtered.slice(0, limit);
}

function hexToRgb(hex) {
  const value = hex.replace('#', '');
  return {
    r: parseInt(value.slice(0, 2), 16),
    g: parseInt(value.slice(2, 4), 16),
    b: parseInt(value.slice(4, 6), 16),
  };
}

function applyTint(png, tint) {
  const { r: tr, g: tg, b: tb } = hexToRgb(tint);
  for (let i = 0; i < png.data.length; i += 4) {
    if (png.data[i + 3] === 0) continue;
    png.data[i] = Math.round(png.data[i] * tr / 255);
    png.data[i + 1] = Math.round(png.data[i + 1] * tg / 255);
    png.data[i + 2] = Math.round(png.data[i + 2] * tb / 255);
  }
  return png;
}

function compositeOverlay(base, overlay) {
  for (let y = 0; y < base.height; y++) {
    for (let x = 0; x < base.width; x++) {
      const idx = (y * base.width + x) * 4;
      const oAlpha = overlay.data[idx + 3];
      if (oAlpha === 0) continue;
      const bAlpha = base.data[idx + 3] / 255;
      const outAlpha = oAlpha / 255 + bAlpha * (1 - oAlpha / 255);
      if (outAlpha === 0) continue;
      for (let c = 0; c < 3; c++) {
        const oVal = overlay.data[idx + c] * (oAlpha / 255);
        const bVal = base.data[idx + c] * bAlpha;
        base.data[idx + c] = Math.round((oVal + bVal * (1 - oAlpha / 255)) / outAlpha);
      }
      base.data[idx + 3] = Math.round(outAlpha * 255);
    }
  }
  return base;
}

function upscaleNearest(png, targetSize) {
  const scale = targetSize / png.width;
  const out = new PNG({ width: targetSize, height: targetSize });
  for (let y = 0; y < targetSize; y++) {
    for (let x = 0; x < targetSize; x++) {
      const srcX = Math.floor(x / scale);
      const srcY = Math.floor(y / scale);
      const srcIdx = (srcY * png.width + srcX) * 4;
      const dstIdx = (y * targetSize + x) * 4;
      out.data[dstIdx] = png.data[srcIdx];
      out.data[dstIdx + 1] = png.data[srcIdx + 1];
      out.data[dstIdx + 2] = png.data[srcIdx + 2];
      out.data[dstIdx + 3] = png.data[srcIdx + 3];
    }
  }
  return out;
}

async function loadPngFromUrl(url) {
  const response = await fetch(url);
  if (!response.ok) throw new Error(`HTTP ${response.status} pour ${url}`);
  const buffer = Buffer.from(await response.arrayBuffer());
  return PNG.sync.read(buffer);
}

async function renderSpawnEgg(id, colors, baseTexture, overlayTexture) {
  const colorInfo = colors[id];
  if (!colorInfo) throw new Error(`Couleurs non trouvées pour ${id}`);
  
  const base = new PNG({ width: baseTexture.width, height: baseTexture.height });
  base.data = Buffer.from(baseTexture.data);
  const overlay = new PNG({ width: overlayTexture.width, height: overlayTexture.height });
  overlay.data = Buffer.from(overlayTexture.data);
  
  applyTint(base, colorInfo.base);
  applyTint(overlay, colorInfo.overlay);
  compositeOverlay(base, overlay);
  
  const upscaled = upscaleNearest(base, size);
  return PNG.sync.write(upscaled);
}

async function main() {
  const response = await fetch(listUrl);
  if (!response.ok) {
    throw new Error(`Impossible de récupérer la liste des items: HTTP ${response.status}`);
  }
  const ids = selectedItemIds(await response.json());
  if (ids.length === 0) {
    throw new Error('Aucun item ne correspond au filtre');
  }

  await fs.mkdir(outputDirectory, { recursive: true });

  let colors = {};
  let baseTexture = null;
  let overlayTexture = null;
  try {
    colors = JSON.parse(await fs.readFile(colorsFile, 'utf8'));
    [baseTexture, overlayTexture] = await Promise.all([
      loadPngFromUrl(baseTextureUrl),
      loadPngFromUrl(overlayTextureUrl),
    ]);
    console.log(`Chargé ${Object.keys(colors).length} couleurs de spawn eggs`);
  } catch (error) {
    console.warn(`Impossible de charger les textures de spawn eggs: ${error.message}`);
  }

  const browser = await chromium.launch({
    headless: true,
    args: [
      '--no-sandbox',
      '--disable-dev-shm-usage',
      '--use-gl=angle',
      '--use-angle=swiftshader',
      '--enable-unsafe-swiftshader',
    ],
  });
  const rendered = [];
  const failures = [];

  try {
    const page = await browser.newPage();
    await page.route('https://assets.mcasset.cloud/**', async route => {
      const response = await fetch(route.request().url());
      await route.fulfill({
        status: response.status,
        headers: Object.fromEntries(response.headers.entries()),
        body: Buffer.from(await response.arrayBuffer()),
      });
    });
    await page.setContent('<!doctype html><html><body></body></html>');
    await page.addScriptTag({ path: require.resolve('minerender/bundle') });
    await page.evaluate(assetVersion => {
      const { AssetLoader, ImageRenderer } = window.MineRender;
      AssetLoader.setVersion(assetVersion);
      window.__itemImageRenderer = new ImageRenderer();
    }, version);

    for (const id of ids) {
      try {
        if (id.endsWith('_spawn_egg') && colors[id] && baseTexture && overlayTexture) {
          const pngBuffer = await renderSpawnEgg(id, colors, baseTexture, overlayTexture);
          await fs.writeFile(path.join(outputDirectory, `${id}.png`), pngBuffer);
          rendered.push(id);
          console.log(`Rendu (tint): ${rendered.length}/${ids.length}: ${id}`);
          continue;
        }
        
        const result = await page.evaluate(async ({ itemId, imageSize }) => {
          const { blob, width, height } = await window.__itemImageRenderer.render(
            [{ item: `minecraft:item/${itemId}`, size: [16, 16] }],
            { size: [imageSize, imageSize], frame: [0, 0, 16, 16] }
          );
          const dataUrl = await new Promise((resolve, reject) => {
            const reader = new FileReader();
            reader.onload = () => resolve(reader.result);
            reader.onerror = () => reject(reader.error);
            reader.readAsDataURL(blob);
          });
          return { width, height, dataUrl };
        }, { itemId: id, imageSize: size });

        if (result.width !== size || result.height !== size) {
          throw new Error(`Dimensions inattendues: ${result.width}x${result.height}`);
        }
        const base64 = result.dataUrl.split(',')[1];
        await fs.writeFile(
          path.join(outputDirectory, `${id}.png`),
          Buffer.from(base64, 'base64')
        );
        rendered.push(id);
        console.log(`Rendu ${rendered.length}/${ids.length}: ${id}`);
      } catch (error) {
        const message = error instanceof Error ? error.message : String(error);
        failures.push({ id, error: message });
        console.error(`Échec pour ${id}: ${message}`);
      }
    }
  } finally {
    await browser.close();
  }

  const manifest = {
    version,
    size: [size, size],
    rendered: rendered.length,
    failed: failures.length,
    items: rendered,
    failures,
  };
  await fs.writeFile(
    path.join(outputDirectory, 'manifest.json'),
    `${JSON.stringify(manifest, null, 2)}\n`
  );

  if (failures.length > 0) {
    throw new Error(`${failures.length} item(s) n'ont pas pu être rendus`);
  }
}

main().catch(error => {
  console.error(error);
  process.exitCode = 1;
});
