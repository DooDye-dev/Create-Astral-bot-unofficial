-- ============================================================================
-- Module:Inventory slot/Aliases
-- Base d'alias pour les slots d'inventaire.
--
-- Les alias permettent de regrouper plusieurs items sous un nom commun
-- (ex: "Any fuel", "Any leather armor").
--
-- Structure : return { [aliasName] = { itemId1, itemId2, ... } }
--   ou      : return { [aliasName] = { title = "...", name = "...", text = "..." } }
--
-- Les itemId sont les IDs officiels : namespace:item
-- ============================================================================

local aliases = {
	-- ===== Groupes d'armures =====
	['Any leather armor'] = { 'minecraft:leather_helmet', 'minecraft:leather_chestplate', 'minecraft:leather_leggings', 'minecraft:leather_boots' },
	['Any iron armor'] = { 'minecraft:iron_helmet', 'minecraft:iron_chestplate', 'minecraft:iron_leggings', 'minecraft:iron_boots' },
	['Any golden armor'] = { 'minecraft:golden_helmet', 'minecraft:golden_chestplate', 'minecraft:golden_leggings', 'minecraft:golden_boots' },
	['Any diamond armor'] = { 'minecraft:diamond_helmet', 'minecraft:diamond_chestplate', 'minecraft:diamond_leggings', 'minecraft:diamond_boots' },
	['Any netherite armor'] = { 'minecraft:netherite_helmet', 'minecraft:netherite_chestplate', 'minecraft:netherite_leggings', 'minecraft:netherite_boots' },
	
	-- ===== Pierres =====
	['Any Cobblestone or Blackstone'] = { 'minecraft:cobblestone', 'minecraft:blackstone' },
	['Any stone-tier block'] = { 'minecraft:cobblestone', 'minecraft:blackstone', 'minecraft:cobbled_deepslate' },
	
	-- ===== Divers =====
	['Any leaves'] = {
		'minecraft:oak_leaves', 'minecraft:spruce_leaves', 'minecraft:birch_leaves',
		'minecraft:acacia_leaves', 'minecraft:jungle_leaves', 'minecraft:dark_oak_leaves',
		'minecraft:mangrove_leaves', 'minecraft:cherry_leaves', 'minecraft:pale_oak_leaves',
		'minecraft:azalea_leaves', 'minecraft:flowering_azalea_leaves',
	},
	['Any Egg'] = { 'minecraft:egg' },
	
	-- ===== Nuggets =====
	['Any Nugget'] = { 'minecraft:iron_nugget', 'minecraft:gold_nugget' },
	
	-- ===== Noms d'affichage =====
	['Button'] = { title = 'Button', name = 'minecraft:stone_button' },
	['Wooden Button'] = { title = 'Button', name = 'minecraft:oak_button' },
	['Milk'] = { title = 'Milk', name = 'minecraft:milk_bucket' },
	['Redstone'] = { title = 'Redstone', name = 'minecraft:redstone' },
	
	-- ===== Elytra =====
	['Elytra'] = { title = '&dElytra', name = 'minecraft:elytra' },
	['Broken Elytra'] = { title = '&dElytra', name = 'minecraft:elytra' },
	
	-- ===== Crossbows =====
	['Arrow Loaded Crossbow'] = { title = 'Crossbow', name = 'minecraft:crossbow' },
	['Firework Loaded Crossbow'] = { title = 'Crossbow', name = 'minecraft:crossbow' },
}

-- ===== Couleurs de rarete des tooltips =====
local yellowTooltips = {
	'minecraft:conduit',
	'minecraft:heart_of_the_sea',
	'minecraft:nautilus_shell',
	'minecraft:recovery_compass',
	'minecraft:totem_of_undying',
	'minecraft:echo_shard',
	'minecraft:goat_horn',
}
for _, id in ipairs( yellowTooltips ) do
	aliases[id] = { title = '&e', name = id }
end

local aquaTooltips = {
	'minecraft:beacon',
	'minecraft:enchanted_book',
	'minecraft:enchanted_golden_apple',
	'minecraft:nether_star',
}
for _, id in ipairs( aquaTooltips ) do
	aliases[id] = { title = '&b', name = id }
end

local magentaTooltips = {
	'minecraft:dragon_egg',
	'minecraft:elytra',
	'minecraft:knowledge_book',
}
for _, id in ipairs( magentaTooltips ) do
	aliases[id] = { title = '&d', name = id }
end

-- ===== Outils et armes =====
-- Format : { material, tool, attackDamage, attackSpeed }
local tools = {
	{ 'Wooden', 'Sword', 4, 1.6 },
	{ 'Stone', 'Sword', 5, 1.6 },
	{ 'Iron', 'Sword', 6, 1.6 },
	{ 'Golden', 'Sword', 4, 1.6 },
	{ 'Diamond', 'Sword', 7, 1.6 },
	{ 'Netherite', 'Sword', 8, 1.6 },
	
	{ 'Wooden', 'Pickaxe', 2, 1.2 },
	{ 'Stone', 'Pickaxe', 3, 1.2 },
	{ 'Iron', 'Pickaxe', 4, 1.2 },
	{ 'Golden', 'Pickaxe', 2, 1.2 },
	{ 'Diamond', 'Pickaxe', 5, 1.2 },
	{ 'Netherite', 'Pickaxe', 6, 1.2 },
	
	{ 'Wooden', 'Axe', 7, 0.8 },
	{ 'Stone', 'Axe', 9, 0.8 },
	{ 'Iron', 'Axe', 9, 0.9 },
	{ 'Golden', 'Axe', 7, 1 },
	{ 'Diamond', 'Axe', 9, 1 },
	{ 'Netherite', 'Axe', 10, 1 },
	
	{ 'Wooden', 'Shovel', 2.5, 1 },
	{ 'Stone', 'Shovel', 3.5, 1 },
	{ 'Iron', 'Shovel', 4.5, 1 },
	{ 'Golden', 'Shovel', 2.5, 1 },
	{ 'Diamond', 'Shovel', 5.5, 1 },
	{ 'Netherite', 'Shovel', 6.5, 1 },
	
	{ 'Wooden', 'Hoe', 1, 1 },
	{ 'Stone', 'Hoe', 1, 2 },
	{ 'Iron', 'Hoe', 1, 3 },
	{ 'Golden', 'Hoe', 1, 1 },
	{ 'Diamond', 'Hoe', 1, 4 },
	{ 'Netherite', 'Hoe', 1, 4 },
}

local materialGroups = {}
local toolGroups = {}

local function materialToId( material )
	local m = material:lower()
	if m == 'golden' then m = 'gold' end
	return m
end

for _, toolProps in ipairs( tools ) do
	local material = toolProps[1]
	local tool = toolProps[2]
	local id = 'minecraft:' .. materialToId(material) .. '_' .. tool:lower()
	local displayName = material .. ' ' .. tool
	local text = '/&7When in Main Hand:/&#160;&2' .. toolProps[3] .. ' Attack Damage/&#160;&2' .. toolProps[4] .. ' Attack Speed'
	
	aliases[displayName] = { title = displayName, name = id, text = text }
	aliases['Damaged ' .. displayName] = { title = displayName, name = id, text = text }
	
	local materialGroup = material:lower()
	local toolGroup = tool:lower()
	
	if tool ~= 'Sword' then
		if not materialGroups[materialGroup] then materialGroups[materialGroup] = {} end
		table.insert( materialGroups[materialGroup], aliases[displayName] )
	end
	if not toolGroups[toolGroup] then toolGroups[toolGroup] = {} end
	table.insert( toolGroups[toolGroup], aliases[displayName] )
end

for materialGroup, items in pairs( materialGroups ) do
	aliases['Any ' .. materialGroup .. ' tools'] = items
end

for toolGroup, items in pairs( toolGroups ) do
	aliases['Any ' .. toolGroup] = items
end

-- ===== Armures : tooltips =====
local armorPieces = {
	{ slot = 'helmet', name = 'Helmet', cap = 'Cap', defense = { Leather = 1, Chainmail = 2, Iron = 2, Golden = 2, Diamond = 3, Netherite = 3 } },
	{ slot = 'chestplate', name = 'Chestplate', cap = 'Tunic', defense = { Leather = 3, Chainmail = 5, Iron = 6, Golden = 5, Diamond = 8, Netherite = 8 } },
	{ slot = 'leggings', name = 'Leggings', cap = 'Pants', defense = { Leather = 2, Chainmail = 4, Iron = 5, Golden = 3, Diamond = 6, Netherite = 6 } },
	{ slot = 'boots', name = 'Boots', cap = 'Boots', defense = { Leather = 1, Chainmail = 1, Iron = 2, Golden = 1, Diamond = 3, Netherite = 3 } },
}

local bodyPartNames = {
	helmet = 'on Head',
	chestplate = 'on Chest',
	leggings = 'on Legs',
	boots = 'on Feet',
}

for _, piece in ipairs( armorPieces ) do
	for material, defense in pairs( piece.defense ) do
		local id = 'minecraft:' .. material:lower() .. '_' .. piece.slot
		local displayName = material .. ' ' .. piece.name
		local title = displayName
		if material == 'Chainmail' then
			title = '&e' .. displayName
		end
		local text = '/&7When ' .. bodyPartNames[piece.slot] .. ':/&9+' .. defense .. ' Armor'
		
		aliases[displayName] = { title = title, name = id, text = text }
		aliases['Damaged ' .. displayName] = { title = title, name = id, text = text }
	end
end

-- ===== Items avec degats =====
local damagedItems = {
	'Bow', 'Brush', 'Carrot on a Stick', 'Crossbow', 'Fishing Rod',
	'Flint and Steel', 'Shears', 'Shield',
}
local damagedIds = {
	['Bow'] = 'minecraft:bow',
	['Brush'] = 'minecraft:brush',
	['Carrot on a Stick'] = 'minecraft:carrot_on_a_stick',
	['Crossbow'] = 'minecraft:crossbow',
	['Fishing Rod'] = 'minecraft:fishing_rod',
	['Flint and Steel'] = 'minecraft:flint_and_steel',
	['Shears'] = 'minecraft:shears',
	['Shield'] = 'minecraft:shield',
}
for _, item in ipairs( damagedItems ) do
	aliases['Damaged ' .. item] = { title = item, name = damagedIds[item] }
end

-- ===== Disques =====
local discs = {
	{ '13', 'C418', '', '&e' },
	{ 'Cat', 'C418', 'cat', '&e' },
	{ 'Blocks', 'C418', 'blocks', '&e' },
	{ 'Chirp', 'C418', 'chirp', '&e' },
	{ 'Far', 'C418', 'far', '&e' },
	{ 'Mall', 'C418', 'mall', '&e' },
	{ 'Mellohi', 'C418', 'mellohi', '&e' },
	{ 'Stal', 'C418', 'stal', '&e' },
	{ 'Strad', 'C418', 'strad', '&e' },
	{ 'Ward', 'C418', 'ward', '&e' },
	{ '11', 'C418', '', '&e' },
	{ 'Wait', 'C418', 'wait', '&e' },
	{ 'Otherside', 'Lena Raine', 'otherside', '&b' },
	{ 'Pigstep', 'Lena Raine', '', '&b' },
	{ '5', 'Samuel Åberg', '', '&e' },
	{ 'Relic', 'Aaron Cherof', '', '&e' },
	{ 'Precipice', 'Aaron Cherof', '', '&e' },
	{ 'Creator', 'Lena Raine', '', '&b' },
	{ 'Creator (Music Box)', 'Lena Raine', '', '&e' },
	{ 'Tears', 'Amos Roddy', '', '&e' },
	{ 'Lava Chicken', 'Hyper Potions', '', '&b' },
	{ 'Bounce', 'fingerspit', '', '&e' },
	{ 'Flurry', 'Hyper Potions', '', '&e' },
}
for _, disc in ipairs( discs ) do
	local rarityColor = disc[4]
	local trackname = disc[1]
	local artist = disc[2]
	if disc[3] ~= '' then
		trackname = disc[3]
	end
	local slug = trackname:gsub(' ', '_'):gsub('%.', ''):lower()
	local id = 'minecraft:music_disc_' .. slug
	aliases['Music Disc ' .. disc[1]] = {
		title = rarityColor .. 'Music Disc',
		name = id,
		text = '&7' .. artist .. ' - ' .. trackname
	}
end

-- ===== Potion sans effets =====
local noEffects = {
	{ 'minecraft:water', 'Water Bottle' },
	{ 'minecraft:awkward_potion', 'Awkward Potion' },
	{ 'minecraft:thick_potion', 'Thick Potion' },
	{ 'minecraft:mundane_potion', 'Mundane Potion' },
}
for _, entry in ipairs(noEffects) do
	aliases[entry[2]] = { name = entry[1], text = '&7No Effects' }
end

return aliases
