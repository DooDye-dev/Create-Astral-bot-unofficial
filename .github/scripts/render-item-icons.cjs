const { chromium } = require('playwright');
const fs = require('node:fs/promises');
const path = require('node:path');

const version = '1.18.2';
const size = 512;
const outputDirectory = path.resolve('output/item-icons-512');
const listUrl = `https://assets.mcasset.cloud/${version}/assets/minecraft/models/item/_list.json`;
const failedIdsFile = path.resolve('.github/failed-ids.txt');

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
