# Create Astral — Wiki_modules

Refonte du système de tooltips/slots pour le wiki Fandom du modpack **Create Astral** (Minecraft Fabric 1.18.2).

## Architecture

### Principe

Tous les items sont référencés par leur **ID officiel** (`namespace:item`), par exemple :
- `minecraft:apple`
- `createastral:swift_andesite`
- `createastral:cogwheel_skull`

La base de données centrale `Module:Inventory slot/Items` associe chaque ID officiel à ses informations d'affichage (mod, nom anglais, liens, food, images et tooltips KubeJS). Les 1 100 entrées vanilla sont figées à Minecraft Java 1.18.2. Le nom affiché utilise le champ `name`, avec déduction de l'ID en repli ; `link` permet de choisir une autre page locale et `url` un lien externe.

### Fichiers

```
wiki/
├── modules/
│   ├── Inventory slot.lua          # Module principal des slots
│   ├── Inventory slot/
│   │   ├── Items.lua               # Base centrale des items (IDs → infos)
│   │   └── Aliases.lua             # Base d'alias (groupes d'items)
│   ├── Recipe table.lua            # Tables de recettes
│   ├── UI.lua                      # UIs (crafting, furnace, etc.)
│   ├── Crafting.lua                # Template Crafting
│   ├── ProcessArgs.lua             # Utilitaire d'args
│   ├── Random.lua                  # Utilitaire aléatoire
│   └── Yesno.lua                   # Utilitaire booléen
├── templates/
│   ├── Inventory slot.mediawiki
│   ├── Crafting.mediawiki
│   ├── Crafting Table.mediawiki
│   └── Slot.mediawiki              # Redirection
└── mediawiki/
    ├── Common.js                   # Tooltips minetip + animations
    └── Common.css                  # Styles
```

## Structure de la base Items

```lua
return {
	["minecraft:apple"] = {
		mod = "Minecraft",
		name = "Apple",
		food = { hunger = 4, saturation = 2.4 },
	},
	["minecraft:rotten_flesh"] = {
		mod = "Minecraft",
		food = { hunger = 4, saturation = 0.8 },
		rotten = true,
		kubeTooltip = { "&aCan be smelted into leather." },
	},
	["createastral:swift_andesite"] = {
		mod = "Create Astral",
		kubeTooltip = { "&aPlace below a block to grant it a speed boost…" },
	},
	["createastral:copper_chain"] = {
		mod = "Create Astral",
		url = "https://minecraft.wiki/w/Copper_chain",
	},
	["minecraft:iron_chain"] = {
		mod = "Minecraft",
		link = "Chain",
	},
	["createastral:some_item"] = {
		mod = "Create Astral",
		image = "Custom_File_Name",
	},
	["createastral:clock"] = {
		mod = "Create Astral",
		images = { "Clock_1", "Clock_2", "Clock_3" },
	},
	["minecraft:oak_planks"] = {
		mod = "Minecraft",
		showTooltip = true,
	},
}
```

## Tooltips KubeJS

Les tooltips KubeJS sont stockés dans `kubeTooltip` de la base Items :
- Chaque entrée du tableau est une ligne ; les lignes sont jointes par `<br>`.
- Les codes couleur Minecraft sont conservés : `&a`, `&7`, `&c`, etc.
- Les `/` ne sont pas convertis.
- La présence de ce champ force l'affichage du tooltip.

Exemples :
```lua
-- Shift tooltip (texte vert)
kubeTooltip = { "&aShift for details" }

-- Lignes toujours visibles
kubeTooltip = { "&7Timestop I", "&7Drawer Slot capacity: &a2x" }

-- Warnings
kubeTooltip = { "&6Warning", "&fHandle with care" }
```

## Utilisation dans les templates

```lua
{{Inventory slot|minecraft:apple}}
{{Inventory slot|createastral:swift_andesite}}
{{Inventory slot|minecraft:diamond_sword,5}}
{{Inventory slot|[&dElytra]minecraft:elytra}}
```

## Statut

- [x] Modules Lua réécrits (IDs, bugs corrigés, code legacy supprimé)
- [x] Common.js / Common.css nettoyés
- [x] Templates réécrits
- [x] Structure Items.lua alignée sur les champs fournis
- [x] Support de `kubeTooltip`, `image`, `images` et `showTooltip`
- [x] Base Items remplie avec les 1 100 items vanilla Java 1.18.2
- [x] Noms anglais figés à Minecraft Java 1.18.2, y compris les cas non dérivables de l’ID
