# Passation pour une autre IA — animation `images` des slots

## Objectif

Corriger l’animation des images sur le wiki Fandom **Create Astral** sans changer les noms de fichiers et sans refaire des purges à l’aveugle.

Le cas de test est `minecraft:oak_planks`. Son entrée dans `Items.lua` contient :

```lua
image = 'Oak Planks.png',
images = { 'Oak Planks.png', 'Dark Oak Planks.png' },
```

Les deux fichiers existent bien sur Fandom :

- [Fichier:Oak Planks.png](https://createastral.fandom.com/fr/wiki/Fichier:Oak_Planks.png)
- [Fichier:Dark Oak Planks.png](https://createastral.fandom.com/fr/wiki/Fichier:Dark_Oak_Planks.png)

## Fichiers fournis

- `Inventory slot.lua` : snapshot exact du [Module:Inventory slot](https://createastral.fandom.com/fr/wiki/Module:Inventory_slot), révision Fandom `1507`, horodatage `2026-12-23T17:34:31Z`.
- `Items.lua` : snapshot exact du [Module:Inventory slot/Items](https://createastral.fandom.com/fr/wiki/Module:Inventory_slot/Items), révision Fandom `1511`, horodatage `2026-12-23T19:13:27Z`.
- `fix-mw-loadData-length.patch` : correctif minimal contre le snapshot `Inventory slot.lua`.

Ces fichiers sont des copies de diagnostic dans un dossier séparé. Ne pas les utiliser pour écraser les modules de production sans relire les autres changements de la branche.

Les valeurs `Heloooooooo`, `ijfjiejf`, `JSPPPPPPP` et les valeurs `food` d’`oak_planks` sont des données de test fournies pour le diagnostic. Ne pas les traiter comme des données officielles du modpack.

## Reproduction

Appel de test utilisé via l’API Fandom `/fr/api.php` :

```text
{{Crafting Table|B1=minecraft:oak_planks|B2=minecraft:oak_planks|Output=minecraft:apple}}
```

Appel direct possible :

```text
{{#invoke:Inventory slot|slot|minecraft:oak_planks}}
```

Résultat observé dans le HTML rendu :

- aucune classe `animated` ;
- aucune classe `animated-subframe` ;
- une seule image statique `Oak Planks.png` ;
- aucun `Dark_Oak_Planks.png` ;
- les tooltips `shiftt`, `info`, `advancedt` et AppleSkin sont pourtant présents.

Résultat attendu après correction :

- un conteneur avec la classe `animated` ;
- un conteneur `animated-subframe` ;
- deux frames, avec `Oak Planks.png` et `Dark Oak Planks.png`.

## Cause racine établie

`mw.loadData` ne retourne pas une table Lua ordinaire directement exploitable. Il retourne une table proxy en lecture seule ; les sous-tables peuvent avoir le même comportement. La [documentation Scribunto](https://www.mediawiki.org/wiki/Extension:Scribunto/Lua_reference_manual#mw.loadData) précise que `pairs()` et `ipairs()` fonctionnent, mais pas correctement `#value`, `next()` ou les fonctions de la bibliothèque `table`. Le [ticket T49096](https://phabricator.wikimedia.org/T49096) documente également le problème du `#` avec les tables imbriquées de `mw.loadData`.

Dans `expandImageFrames`, la condition actuelle est :

```lua
if entry and type( entry.images ) == 'table' and #entry.images > 0 then
```

Sous Scribunto, `#entry.images` peut valoir `0`, même lorsque `entry.images` contient deux éléments. La condition est donc fausse et `expandImageFrames` ne crée jamais les frames animées. Les accès `entry.images[1]` et `ipairs( entry.images )` fonctionnent.

Ce n’est pas un problème de noms de fichiers, de `image` seul, de `Common.js` ou d’une purge supplémentaire.

## Correctif minimal

Dans `expandImageFrames`, remplacer la condition par :

```lua
if entry and type( entry.images ) == 'table' and entry.images[1] ~= nil then
```

Le patch fourni contient aussi la correction analogue pour `kubeTooltip`, qui utilise actuellement `#kubeTooltip` et `table.concat` directement sur une table de `mw.loadData` :

```lua
local kubeTooltip = entry.kubeTooltip
if type( kubeTooltip ) == 'table' and kubeTooltip[1] ~= nil then
    local tooltipLines = {}
    for _, line in ipairs( kubeTooltip ) do
        tooltipLines[#tooltipLines + 1] = line
    end
    richParts[#richParts + 1] = table.concat( tooltipLines, '<br>' )
end
```

Pour appliquer le patch au snapshot :

```bash
cd wiki/handoff/image-animation
git apply --check fix-mw-loadData-length.patch
git apply fix-mw-loadData-length.patch
```

Ne pas supprimer `image = 'Oak Planks.png'` : `expandImageFrames` remplace `imageFrame.image` pour chaque frame et le fallback statique peut rester.

## Vérifications déjà effectuées

- Les sources exactes du serveur, testées avec des tables Lua normales, produisent `animated = 1`, `subframe = 1` et deux fichiers.
- Une simulation de tables proxies reproduit le bug du serveur : `#entry.images = 0`, condition fausse, zéro frame animée.
- Avec la condition `entry.images[1] ~= nil`, la même simulation produit `animated = 1`, `subframe = 1` et deux fichiers.
- `ipairs( entry.images )` parcourt bien les deux images.
- Le correctif `kubeTooltip` a également été testé avec deux lignes dans une table proxy : `line1<br>line2` est bien produit.

## Contraintes pour la suite

- Geler les données vanilla à **Minecraft Java 1.18.2** ; ne pas importer les renommages ou items postérieurs.
- Ne pas réécrire globalement `Aliases.lua` pour ce bug.
- Ne pas recommencer les purges comme première action : elles n’ont pas résolu le défaut de code.
- Après correction, vérifier le HTML rendu et les deux noms de fichiers, pas seulement l’absence d’erreur Lua.
