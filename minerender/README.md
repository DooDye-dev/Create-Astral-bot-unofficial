# MineRender sur Neocities

`index.html` rend des items et blocs Minecraft en 3D interactive : vanilla **1.18.2** + assets d'un mod, via un JAR de mod uploadé comme resource pack. À héberger sur Neocities, puis à iframe dans le wiki Fandom.

## Fichiers à uploader sur Neocities

- `index.html`
- `mod.jar` : le JAR du mod (ex. Create 1.18.2) renommé `mod.jar`. Optionnel : sans lui, seul le vanilla fonctionne. Le bundle MineRender V2 est chargé depuis unpkg (CDN).

## Tester sur ton site

- `https://<pseudo>.neocities.org/?item=minecraft:apple`
- `https://<pseudo>.neocities.org/?item=create:brass_ingot`
- `https://<pseudo>.neocities.org/?block=create:brass_block`

La page propose aussi un formulaire pour changer d'item/bloc sans réécrire l'URL.

## Intégrer dans le wiki Fandom

```html
<iframe src="https://<pseudo>.neocities.org/?block=create:brass_block" title="Brass Block" width="320" height="320" loading="lazy" style="border:0"></iframe>
```

Dans un attribut HTML, écrire `&amp;` entre les paramètres d'URL. À valider d'abord sur une page de test : le sanitizer Fandom peut filtrer les iframes.

Limites : les propriétés de blockstate (ex. `facing`) ne sont pas gérées, et l'hébergement est statique (pas de rendu PNG serveur).

## Vérifications faites

- Bundle MineRender V2 (unpkg `beta`) : `Renderer`, `AssetLoader`, `AssetKey`, `Models`, `BlockStates`, `ArchiveAssetSource` présents sur le global `MineRender`.
- `AssetLoader.setVersion('1.18.2')` → assets vanilla 1.18.2 sur `assets.mcasset.cloud/1.18.2`.
- `BlockStates.get` et `Models.getMerged` lus avec succès depuis un ZIP de mod factice via `ArchiveAssetSource.blob` + `AssetLoader.addSource`.
- Rendu WebGL non testé hors navigateur : à valider sur ton site Neocities.
