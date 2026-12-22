# Create Astral — Wiki_modules

Refonte du système de tooltips/slots pour le wiki Fandom du modpack **Create Astral** (Minecraft Fabric 1.18.2).

## Architecture

### Principe

Tous les items sont référencés par leur **ID officiel** (`namespace:item`), par exemple :
- `minecraft:apple`
- `createastral:swift_andesite`
- `createastral:cogwheel_skull`

La base de données centrale `Module:Inventory slot/Items` fait la correspondance entre l'ID et les informations d'affichage (nom de page, mod, liens, food, tooltips KubeJS).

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
		name = "Apple",                          -- nom de page wiki
		food = { hunger = 4, saturation = 0.3 }, -- AppleSkin
	},
	["createastral:swift_andesite"] = {
		mod = "Create Astral",                   -- affiché en tooltip Jade
		kubeTooltip = "&aShift for details",     -- tooltip KubeJS
	},
	["createastral:some_item"] = {
		link = "Custom Page",                    -- page locale custom
		-- ou
		url = "https://...",                     -- URL externe (prioritaire)
	},
}
```

## Tooltips KubeJS

Les tooltips KubeJS sont stockés dans `kubeTooltip` de la base Items :
- Séparateur de lignes : `/`
- Codes couleur Minecraft conservés : `&a`, `&7`, `&c`, etc.
- Convertis en HTML `<br>` dans `data-minetip-html`

Exemples :
```lua
-- Shift tooltip (texte vert)
kubeTooltip = "&aShift for details"

-- Lignes toujours visibles
kubeTooltip = "&7Timestop I/&7Drawer Slot capacity: &a2x"

-- Warnings
kubeTooltip = "&6Warning/&fHandle with care"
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
- [x] Squelettes Items.lua et Aliases.lua créés
- [ ] Base Items remplie avec les données réelles (en attente de l'utilisateur)
- [ ] Mapping nom → ID généré pour tous les items vanilla et mods
