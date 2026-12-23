-- ============================================================================
-- Module:Inventory slot/Items — Base centrale des items
-- Clés = IDs officiels (namespace:item)
--
-- Champs :
--   name        : nom anglais affiché, figé à Minecraft Java 1.18.2
--   mod         : nom du mod affiché en bleu italique dans le tooltip Jade
--   food        : { hunger = number, saturation = number } pour AppleSkin
--   rotten      : true pour les barres « pourries » d'AppleSkin
--   kubeTooltip : tableau de lignes de tooltip KubeJS
--   url         : lien externe, prioritaire sur link
--   link        : page locale custom ; défaut : page déduite du nom affiché
--   image       : fichier image custom unique
--   images      : tableau de fichiers pour l'animation des frames
--   showTooltip : true pour forcer l'affichage du tooltip
--
-- Le nom affiché utilise name, puis est déduit de l'ID si ce champ est absent.
-- ============================================================================

return {
    ['minecraft:stone'] = {
        mod = 'Minecraft',
        name = 'Stone',
    },
    ['minecraft:granite'] = {
        mod = 'Minecraft',
        name = 'Granite',
    },
    ['minecraft:polished_granite'] = {
        mod = 'Minecraft',
        name = 'Polished Granite',
    },
    ['minecraft:diorite'] = {
        mod = 'Minecraft',
        name = 'Diorite',
    },
    ['minecraft:polished_diorite'] = {
        mod = 'Minecraft',
        name = 'Polished Diorite',
    },
    ['minecraft:andesite'] = {
        mod = 'Minecraft',
        name = 'Andesite',
    },
    ['minecraft:polished_andesite'] = {
        mod = 'Minecraft',
        name = 'Polished Andesite',
    },
    ['minecraft:deepslate'] = {
        mod = 'Minecraft',
        name = 'Deepslate',
    },
    ['minecraft:cobbled_deepslate'] = {
        mod = 'Minecraft',
        name = 'Cobbled Deepslate',
    },
    ['minecraft:polished_deepslate'] = {
        mod = 'Minecraft',
        name = 'Polished Deepslate',
    },
    ['minecraft:calcite'] = {
        mod = 'Minecraft',
        name = 'Calcite',
    },
    ['minecraft:tuff'] = {
        mod = 'Minecraft',
        name = 'Tuff',
    },
    ['minecraft:dripstone_block'] = {
        mod = 'Minecraft',
        name = 'Dripstone Block',
    },
    ['minecraft:grass_block'] = {
        mod = 'Minecraft',
        name = 'Grass Block',
    },
    ['minecraft:dirt'] = {
        mod = 'Minecraft',
        name = 'Dirt',
    },
    ['minecraft:coarse_dirt'] = {
        mod = 'Minecraft',
        name = 'Coarse Dirt',
    },
    ['minecraft:podzol'] = {
        mod = 'Minecraft',
        name = 'Podzol',
    },
    ['minecraft:rooted_dirt'] = {
        mod = 'Minecraft',
        name = 'Rooted Dirt',
    },
    ['minecraft:crimson_nylium'] = {
        mod = 'Minecraft',
        name = 'Crimson Nylium',
    },
    ['minecraft:warped_nylium'] = {
        mod = 'Minecraft',
        name = 'Warped Nylium',
    },
    ['minecraft:cobblestone'] = {
        mod = 'Minecraft',
        name = 'Cobblestone',
    },
    ['minecraft:oak_planks'] = {
        mod = 'Minecraft',
        name = 'Oak Planks',
        shiftt = 'Heloooooooo',
        showTooltip = true,
    },
    ['minecraft:spruce_planks'] = {
        mod = 'Minecraft',
        name = 'Spruce Planks',
    },
    ['minecraft:birch_planks'] = {
        mod = 'Minecraft',
        name = 'Birch Planks',
    },
    ['minecraft:jungle_planks'] = {
        mod = 'Minecraft',
        name = 'Jungle Planks',
    },
    ['minecraft:acacia_planks'] = {
        mod = 'Minecraft',
        name = 'Acacia Planks',
    },
    ['minecraft:dark_oak_planks'] = {
        mod = 'Minecraft',
        name = 'Dark Oak Planks',
    },
    ['minecraft:crimson_planks'] = {
        mod = 'Minecraft',
        name = 'Crimson Planks',
    },
    ['minecraft:warped_planks'] = {
        mod = 'Minecraft',
        name = 'Warped Planks',
    },
    ['minecraft:oak_sapling'] = {
        mod = 'Minecraft',
        name = 'Oak Sapling',
    },
    ['minecraft:spruce_sapling'] = {
        mod = 'Minecraft',
        name = 'Spruce Sapling',
    },
    ['minecraft:birch_sapling'] = {
        mod = 'Minecraft',
        name = 'Birch Sapling',
    },
    ['minecraft:jungle_sapling'] = {
        mod = 'Minecraft',
        name = 'Jungle Sapling',
    },
    ['minecraft:acacia_sapling'] = {
        mod = 'Minecraft',
        name = 'Acacia Sapling',
    },
    ['minecraft:dark_oak_sapling'] = {
        mod = 'Minecraft',
        name = 'Dark Oak Sapling',
    },
    ['minecraft:bedrock'] = {
        mod = 'Minecraft',
        name = 'Bedrock',
    },
    ['minecraft:sand'] = {
        mod = 'Minecraft',
        name = 'Sand',
    },
    ['minecraft:red_sand'] = {
        mod = 'Minecraft',
        name = 'Red Sand',
    },
    ['minecraft:gravel'] = {
        mod = 'Minecraft',
        name = 'Gravel',
    },
    ['minecraft:coal_ore'] = {
        mod = 'Minecraft',
        name = 'Coal Ore',
    },
    ['minecraft:deepslate_coal_ore'] = {
        mod = 'Minecraft',
        name = 'Deepslate Coal Ore',
    },
    ['minecraft:iron_ore'] = {
        mod = 'Minecraft',
        name = 'Iron Ore',
    },
    ['minecraft:deepslate_iron_ore'] = {
        mod = 'Minecraft',
        name = 'Deepslate Iron Ore',
    },
    ['minecraft:copper_ore'] = {
        mod = 'Minecraft',
        name = 'Copper Ore',
    },
    ['minecraft:deepslate_copper_ore'] = {
        mod = 'Minecraft',
        name = 'Deepslate Copper Ore',
    },
    ['minecraft:gold_ore'] = {
        mod = 'Minecraft',
        name = 'Gold Ore',
    },
    ['minecraft:deepslate_gold_ore'] = {
        mod = 'Minecraft',
        name = 'Deepslate Gold Ore',
    },
    ['minecraft:redstone_ore'] = {
        mod = 'Minecraft',
        name = 'Redstone Ore',
    },
    ['minecraft:deepslate_redstone_ore'] = {
        mod = 'Minecraft',
        name = 'Deepslate Redstone Ore',
    },
    ['minecraft:emerald_ore'] = {
        mod = 'Minecraft',
        name = 'Emerald Ore',
    },
    ['minecraft:deepslate_emerald_ore'] = {
        mod = 'Minecraft',
        name = 'Deepslate Emerald Ore',
    },
    ['minecraft:lapis_ore'] = {
        mod = 'Minecraft',
        name = 'Lapis Lazuli Ore',
    },
    ['minecraft:deepslate_lapis_ore'] = {
        mod = 'Minecraft',
        name = 'Deepslate Lapis Lazuli Ore',
    },
    ['minecraft:diamond_ore'] = {
        mod = 'Minecraft',
        name = 'Diamond Ore',
    },
    ['minecraft:deepslate_diamond_ore'] = {
        mod = 'Minecraft',
        name = 'Deepslate Diamond Ore',
    },
    ['minecraft:nether_gold_ore'] = {
        mod = 'Minecraft',
        name = 'Nether Gold Ore',
    },
    ['minecraft:nether_quartz_ore'] = {
        mod = 'Minecraft',
        name = 'Nether Quartz Ore',
    },
    ['minecraft:ancient_debris'] = {
        mod = 'Minecraft',
        name = 'Ancient Debris',
    },
    ['minecraft:coal_block'] = {
        mod = 'Minecraft',
        name = 'Block of Coal',
    },
    ['minecraft:raw_iron_block'] = {
        mod = 'Minecraft',
        name = 'Block of Raw Iron',
    },
    ['minecraft:raw_copper_block'] = {
        mod = 'Minecraft',
        name = 'Block of Raw Copper',
    },
    ['minecraft:raw_gold_block'] = {
        mod = 'Minecraft',
        name = 'Block of Raw Gold',
    },
    ['minecraft:amethyst_block'] = {
        mod = 'Minecraft',
        name = 'Block of Amethyst',
    },
    ['minecraft:budding_amethyst'] = {
        mod = 'Minecraft',
        name = 'Budding Amethyst',
    },
    ['minecraft:iron_block'] = {
        mod = 'Minecraft',
        name = 'Block of Iron',
    },
    ['minecraft:copper_block'] = {
        mod = 'Minecraft',
        name = 'Block of Copper',
    },
    ['minecraft:gold_block'] = {
        mod = 'Minecraft',
        name = 'Block of Gold',
    },
    ['minecraft:diamond_block'] = {
        mod = 'Minecraft',
        name = 'Block of Diamond',
    },
    ['minecraft:netherite_block'] = {
        mod = 'Minecraft',
        name = 'Block of Netherite',
    },
    ['minecraft:exposed_copper'] = {
        mod = 'Minecraft',
        name = 'Exposed Copper',
    },
    ['minecraft:weathered_copper'] = {
        mod = 'Minecraft',
        name = 'Weathered Copper',
    },
    ['minecraft:oxidized_copper'] = {
        mod = 'Minecraft',
        name = 'Oxidized Copper',
    },
    ['minecraft:cut_copper'] = {
        mod = 'Minecraft',
        name = 'Cut Copper',
    },
    ['minecraft:exposed_cut_copper'] = {
        mod = 'Minecraft',
        name = 'Exposed Cut Copper',
    },
    ['minecraft:weathered_cut_copper'] = {
        mod = 'Minecraft',
        name = 'Weathered Cut Copper',
    },
    ['minecraft:oxidized_cut_copper'] = {
        mod = 'Minecraft',
        name = 'Oxidized Cut Copper',
    },
    ['minecraft:cut_copper_stairs'] = {
        mod = 'Minecraft',
        name = 'Cut Copper Stairs',
    },
    ['minecraft:exposed_cut_copper_stairs'] = {
        mod = 'Minecraft',
        name = 'Exposed Cut Copper Stairs',
    },
    ['minecraft:weathered_cut_copper_stairs'] = {
        mod = 'Minecraft',
        name = 'Weathered Cut Copper Stairs',
    },
    ['minecraft:oxidized_cut_copper_stairs'] = {
        mod = 'Minecraft',
        name = 'Oxidized Cut Copper Stairs',
    },
    ['minecraft:cut_copper_slab'] = {
        mod = 'Minecraft',
        name = 'Cut Copper Slab',
    },
    ['minecraft:exposed_cut_copper_slab'] = {
        mod = 'Minecraft',
        name = 'Exposed Cut Copper Slab',
    },
    ['minecraft:weathered_cut_copper_slab'] = {
        mod = 'Minecraft',
        name = 'Weathered Cut Copper Slab',
    },
    ['minecraft:oxidized_cut_copper_slab'] = {
        mod = 'Minecraft',
        name = 'Oxidized Cut Copper Slab',
    },
    ['minecraft:waxed_copper_block'] = {
        mod = 'Minecraft',
        name = 'Waxed Block of Copper',
    },
    ['minecraft:waxed_exposed_copper'] = {
        mod = 'Minecraft',
        name = 'Waxed Exposed Copper',
    },
    ['minecraft:waxed_weathered_copper'] = {
        mod = 'Minecraft',
        name = 'Waxed Weathered Copper',
    },
    ['minecraft:waxed_oxidized_copper'] = {
        mod = 'Minecraft',
        name = 'Waxed Oxidized Copper',
    },
    ['minecraft:waxed_cut_copper'] = {
        mod = 'Minecraft',
        name = 'Waxed Cut Copper',
    },
    ['minecraft:waxed_exposed_cut_copper'] = {
        mod = 'Minecraft',
        name = 'Waxed Exposed Cut Copper',
    },
    ['minecraft:waxed_weathered_cut_copper'] = {
        mod = 'Minecraft',
        name = 'Waxed Weathered Cut Copper',
    },
    ['minecraft:waxed_oxidized_cut_copper'] = {
        mod = 'Minecraft',
        name = 'Waxed Oxidized Cut Copper',
    },
    ['minecraft:waxed_cut_copper_stairs'] = {
        mod = 'Minecraft',
        name = 'Waxed Cut Copper Stairs',
    },
    ['minecraft:waxed_exposed_cut_copper_stairs'] = {
        mod = 'Minecraft',
        name = 'Waxed Exposed Cut Copper Stairs',
    },
    ['minecraft:waxed_weathered_cut_copper_stairs'] = {
        mod = 'Minecraft',
        name = 'Waxed Weathered Cut Copper Stairs',
    },
    ['minecraft:waxed_oxidized_cut_copper_stairs'] = {
        mod = 'Minecraft',
        name = 'Waxed Oxidized Cut Copper Stairs',
    },
    ['minecraft:waxed_cut_copper_slab'] = {
        mod = 'Minecraft',
        name = 'Waxed Cut Copper Slab',
    },
    ['minecraft:waxed_exposed_cut_copper_slab'] = {
        mod = 'Minecraft',
        name = 'Waxed Exposed Cut Copper Slab',
    },
    ['minecraft:waxed_weathered_cut_copper_slab'] = {
        mod = 'Minecraft',
        name = 'Waxed Weathered Cut Copper Slab',
    },
    ['minecraft:waxed_oxidized_cut_copper_slab'] = {
        mod = 'Minecraft',
        name = 'Waxed Oxidized Cut Copper Slab',
    },
    ['minecraft:oak_log'] = {
        mod = 'Minecraft',
        name = 'Oak Log',
    },
    ['minecraft:spruce_log'] = {
        mod = 'Minecraft',
        name = 'Spruce Log',
    },
    ['minecraft:birch_log'] = {
        mod = 'Minecraft',
        name = 'Birch Log',
    },
    ['minecraft:jungle_log'] = {
        mod = 'Minecraft',
        name = 'Jungle Log',
    },
    ['minecraft:acacia_log'] = {
        mod = 'Minecraft',
        name = 'Acacia Log',
    },
    ['minecraft:dark_oak_log'] = {
        mod = 'Minecraft',
        name = 'Dark Oak Log',
    },
    ['minecraft:crimson_stem'] = {
        mod = 'Minecraft',
        name = 'Crimson Stem',
    },
    ['minecraft:warped_stem'] = {
        mod = 'Minecraft',
        name = 'Warped Stem',
    },
    ['minecraft:stripped_oak_log'] = {
        mod = 'Minecraft',
        name = 'Stripped Oak Log',
    },
    ['minecraft:stripped_spruce_log'] = {
        mod = 'Minecraft',
        name = 'Stripped Spruce Log',
    },
    ['minecraft:stripped_birch_log'] = {
        mod = 'Minecraft',
        name = 'Stripped Birch Log',
    },
    ['minecraft:stripped_jungle_log'] = {
        mod = 'Minecraft',
        name = 'Stripped Jungle Log',
    },
    ['minecraft:stripped_acacia_log'] = {
        mod = 'Minecraft',
        name = 'Stripped Acacia Log',
    },
    ['minecraft:stripped_dark_oak_log'] = {
        mod = 'Minecraft',
        name = 'Stripped Dark Oak Log',
    },
    ['minecraft:stripped_crimson_stem'] = {
        mod = 'Minecraft',
        name = 'Stripped Crimson Stem',
    },
    ['minecraft:stripped_warped_stem'] = {
        mod = 'Minecraft',
        name = 'Stripped Warped Stem',
    },
    ['minecraft:stripped_oak_wood'] = {
        mod = 'Minecraft',
        name = 'Stripped Oak Wood',
    },
    ['minecraft:stripped_spruce_wood'] = {
        mod = 'Minecraft',
        name = 'Stripped Spruce Wood',
    },
    ['minecraft:stripped_birch_wood'] = {
        mod = 'Minecraft',
        name = 'Stripped Birch Wood',
    },
    ['minecraft:stripped_jungle_wood'] = {
        mod = 'Minecraft',
        name = 'Stripped Jungle Wood',
    },
    ['minecraft:stripped_acacia_wood'] = {
        mod = 'Minecraft',
        name = 'Stripped Acacia Wood',
    },
    ['minecraft:stripped_dark_oak_wood'] = {
        mod = 'Minecraft',
        name = 'Stripped Dark Oak Wood',
    },
    ['minecraft:stripped_crimson_hyphae'] = {
        mod = 'Minecraft',
        name = 'Stripped Crimson Hyphae',
    },
    ['minecraft:stripped_warped_hyphae'] = {
        mod = 'Minecraft',
        name = 'Stripped Warped Hyphae',
    },
    ['minecraft:oak_wood'] = {
        mod = 'Minecraft',
        name = 'Oak Wood',
    },
    ['minecraft:spruce_wood'] = {
        mod = 'Minecraft',
        name = 'Spruce Wood',
    },
    ['minecraft:birch_wood'] = {
        mod = 'Minecraft',
        name = 'Birch Wood',
    },
    ['minecraft:jungle_wood'] = {
        mod = 'Minecraft',
        name = 'Jungle Wood',
    },
    ['minecraft:acacia_wood'] = {
        mod = 'Minecraft',
        name = 'Acacia Wood',
    },
    ['minecraft:dark_oak_wood'] = {
        mod = 'Minecraft',
        name = 'Dark Oak Wood',
    },
    ['minecraft:crimson_hyphae'] = {
        mod = 'Minecraft',
        name = 'Crimson Hyphae',
    },
    ['minecraft:warped_hyphae'] = {
        mod = 'Minecraft',
        name = 'Warped Hyphae',
    },
    ['minecraft:oak_leaves'] = {
        mod = 'Minecraft',
        name = 'Oak Leaves',
    },
    ['minecraft:spruce_leaves'] = {
        mod = 'Minecraft',
        name = 'Spruce Leaves',
    },
    ['minecraft:birch_leaves'] = {
        mod = 'Minecraft',
        name = 'Birch Leaves',
    },
    ['minecraft:jungle_leaves'] = {
        mod = 'Minecraft',
        name = 'Jungle Leaves',
    },
    ['minecraft:acacia_leaves'] = {
        mod = 'Minecraft',
        name = 'Acacia Leaves',
    },
    ['minecraft:dark_oak_leaves'] = {
        mod = 'Minecraft',
        name = 'Dark Oak Leaves',
    },
    ['minecraft:azalea_leaves'] = {
        mod = 'Minecraft',
        name = 'Azalea Leaves',
    },
    ['minecraft:flowering_azalea_leaves'] = {
        mod = 'Minecraft',
        name = 'Flowering Azalea Leaves',
    },
    ['minecraft:sponge'] = {
        mod = 'Minecraft',
        name = 'Sponge',
    },
    ['minecraft:wet_sponge'] = {
        mod = 'Minecraft',
        name = 'Wet Sponge',
    },
    ['minecraft:glass'] = {
        mod = 'Minecraft',
        name = 'Glass',
    },
    ['minecraft:tinted_glass'] = {
        mod = 'Minecraft',
        name = 'Tinted Glass',
    },
    ['minecraft:lapis_block'] = {
        mod = 'Minecraft',
        name = 'Block of Lapis Lazuli',
    },
    ['minecraft:sandstone'] = {
        mod = 'Minecraft',
        name = 'Sandstone',
    },
    ['minecraft:chiseled_sandstone'] = {
        mod = 'Minecraft',
        name = 'Chiseled Sandstone',
    },
    ['minecraft:cut_sandstone'] = {
        mod = 'Minecraft',
        name = 'Cut Sandstone',
    },
    ['minecraft:cobweb'] = {
        mod = 'Minecraft',
        name = 'Cobweb',
    },
    ['minecraft:grass'] = {
        mod = 'Minecraft',
        name = 'Grass',
    },
    ['minecraft:fern'] = {
        mod = 'Minecraft',
        name = 'Fern',
    },
    ['minecraft:azalea'] = {
        mod = 'Minecraft',
        name = 'Azalea',
    },
    ['minecraft:flowering_azalea'] = {
        mod = 'Minecraft',
        name = 'Flowering Azalea',
    },
    ['minecraft:dead_bush'] = {
        mod = 'Minecraft',
        name = 'Dead Bush',
    },
    ['minecraft:seagrass'] = {
        mod = 'Minecraft',
        name = 'Seagrass',
    },
    ['minecraft:sea_pickle'] = {
        mod = 'Minecraft',
        name = 'Sea Pickle',
    },
    ['minecraft:white_wool'] = {
        mod = 'Minecraft',
        name = 'White Wool',
    },
    ['minecraft:orange_wool'] = {
        mod = 'Minecraft',
        name = 'Orange Wool',
    },
    ['minecraft:magenta_wool'] = {
        mod = 'Minecraft',
        name = 'Magenta Wool',
    },
    ['minecraft:light_blue_wool'] = {
        mod = 'Minecraft',
        name = 'Light Blue Wool',
    },
    ['minecraft:yellow_wool'] = {
        mod = 'Minecraft',
        name = 'Yellow Wool',
    },
    ['minecraft:lime_wool'] = {
        mod = 'Minecraft',
        name = 'Lime Wool',
    },
    ['minecraft:pink_wool'] = {
        mod = 'Minecraft',
        name = 'Pink Wool',
    },
    ['minecraft:gray_wool'] = {
        mod = 'Minecraft',
        name = 'Gray Wool',
    },
    ['minecraft:light_gray_wool'] = {
        mod = 'Minecraft',
        name = 'Light Gray Wool',
    },
    ['minecraft:cyan_wool'] = {
        mod = 'Minecraft',
        name = 'Cyan Wool',
    },
    ['minecraft:purple_wool'] = {
        mod = 'Minecraft',
        name = 'Purple Wool',
    },
    ['minecraft:blue_wool'] = {
        mod = 'Minecraft',
        name = 'Blue Wool',
    },
    ['minecraft:brown_wool'] = {
        mod = 'Minecraft',
        name = 'Brown Wool',
    },
    ['minecraft:green_wool'] = {
        mod = 'Minecraft',
        name = 'Green Wool',
    },
    ['minecraft:red_wool'] = {
        mod = 'Minecraft',
        name = 'Red Wool',
    },
    ['minecraft:black_wool'] = {
        mod = 'Minecraft',
        name = 'Black Wool',
    },
    ['minecraft:dandelion'] = {
        mod = 'Minecraft',
        name = 'Dandelion',
    },
    ['minecraft:poppy'] = {
        mod = 'Minecraft',
        name = 'Poppy',
    },
    ['minecraft:blue_orchid'] = {
        mod = 'Minecraft',
        name = 'Blue Orchid',
    },
    ['minecraft:allium'] = {
        mod = 'Minecraft',
        name = 'Allium',
    },
    ['minecraft:azure_bluet'] = {
        mod = 'Minecraft',
        name = 'Azure Bluet',
    },
    ['minecraft:red_tulip'] = {
        mod = 'Minecraft',
        name = 'Red Tulip',
    },
    ['minecraft:orange_tulip'] = {
        mod = 'Minecraft',
        name = 'Orange Tulip',
    },
    ['minecraft:white_tulip'] = {
        mod = 'Minecraft',
        name = 'White Tulip',
    },
    ['minecraft:pink_tulip'] = {
        mod = 'Minecraft',
        name = 'Pink Tulip',
    },
    ['minecraft:oxeye_daisy'] = {
        mod = 'Minecraft',
        name = 'Oxeye Daisy',
    },
    ['minecraft:cornflower'] = {
        mod = 'Minecraft',
        name = 'Cornflower',
    },
    ['minecraft:lily_of_the_valley'] = {
        mod = 'Minecraft',
        name = 'Lily of the Valley',
    },
    ['minecraft:wither_rose'] = {
        mod = 'Minecraft',
        name = 'Wither Rose',
    },
    ['minecraft:spore_blossom'] = {
        mod = 'Minecraft',
        name = 'Spore Blossom',
    },
    ['minecraft:brown_mushroom'] = {
        mod = 'Minecraft',
        name = 'Brown Mushroom',
    },
    ['minecraft:red_mushroom'] = {
        mod = 'Minecraft',
        name = 'Red Mushroom',
    },
    ['minecraft:crimson_fungus'] = {
        mod = 'Minecraft',
        name = 'Crimson Fungus',
    },
    ['minecraft:warped_fungus'] = {
        mod = 'Minecraft',
        name = 'Warped Fungus',
    },
    ['minecraft:crimson_roots'] = {
        mod = 'Minecraft',
        name = 'Crimson Roots',
    },
    ['minecraft:warped_roots'] = {
        mod = 'Minecraft',
        name = 'Warped Roots',
    },
    ['minecraft:nether_sprouts'] = {
        mod = 'Minecraft',
        name = 'Nether Sprouts',
    },
    ['minecraft:weeping_vines'] = {
        mod = 'Minecraft',
        name = 'Weeping Vines',
    },
    ['minecraft:twisting_vines'] = {
        mod = 'Minecraft',
        name = 'Twisting Vines',
    },
    ['minecraft:sugar_cane'] = {
        mod = 'Minecraft',
        name = 'Sugar Cane',
    },
    ['minecraft:kelp'] = {
        mod = 'Minecraft',
        name = 'Kelp',
    },
    ['minecraft:moss_carpet'] = {
        mod = 'Minecraft',
        name = 'Moss Carpet',
    },
    ['minecraft:moss_block'] = {
        mod = 'Minecraft',
        name = 'Moss Block',
    },
    ['minecraft:hanging_roots'] = {
        mod = 'Minecraft',
        name = 'Hanging Roots',
    },
    ['minecraft:big_dripleaf'] = {
        mod = 'Minecraft',
        name = 'Big Dripleaf',
    },
    ['minecraft:small_dripleaf'] = {
        mod = 'Minecraft',
        name = 'Small Dripleaf',
    },
    ['minecraft:bamboo'] = {
        mod = 'Minecraft',
        name = 'Bamboo',
    },
    ['minecraft:oak_slab'] = {
        mod = 'Minecraft',
        name = 'Oak Slab',
    },
    ['minecraft:spruce_slab'] = {
        mod = 'Minecraft',
        name = 'Spruce Slab',
    },
    ['minecraft:birch_slab'] = {
        mod = 'Minecraft',
        name = 'Birch Slab',
    },
    ['minecraft:jungle_slab'] = {
        mod = 'Minecraft',
        name = 'Jungle Slab',
    },
    ['minecraft:acacia_slab'] = {
        mod = 'Minecraft',
        name = 'Acacia Slab',
    },
    ['minecraft:dark_oak_slab'] = {
        mod = 'Minecraft',
        name = 'Dark Oak Slab',
    },
    ['minecraft:crimson_slab'] = {
        mod = 'Minecraft',
        name = 'Crimson Slab',
    },
    ['minecraft:warped_slab'] = {
        mod = 'Minecraft',
        name = 'Warped Slab',
    },
    ['minecraft:stone_slab'] = {
        mod = 'Minecraft',
        name = 'Stone Slab',
    },
    ['minecraft:smooth_stone_slab'] = {
        mod = 'Minecraft',
        name = 'Smooth Stone Slab',
    },
    ['minecraft:sandstone_slab'] = {
        mod = 'Minecraft',
        name = 'Sandstone Slab',
    },
    ['minecraft:cut_sandstone_slab'] = {
        mod = 'Minecraft',
        name = 'Cut Sandstone Slab',
    },
    ['minecraft:petrified_oak_slab'] = {
        mod = 'Minecraft',
        name = 'Petrified Oak Slab',
    },
    ['minecraft:cobblestone_slab'] = {
        mod = 'Minecraft',
        name = 'Cobblestone Slab',
    },
    ['minecraft:brick_slab'] = {
        mod = 'Minecraft',
        name = 'Brick Slab',
    },
    ['minecraft:stone_brick_slab'] = {
        mod = 'Minecraft',
        name = 'Stone Brick Slab',
    },
    ['minecraft:nether_brick_slab'] = {
        mod = 'Minecraft',
        name = 'Nether Brick Slab',
    },
    ['minecraft:quartz_slab'] = {
        mod = 'Minecraft',
        name = 'Quartz Slab',
    },
    ['minecraft:red_sandstone_slab'] = {
        mod = 'Minecraft',
        name = 'Red Sandstone Slab',
    },
    ['minecraft:cut_red_sandstone_slab'] = {
        mod = 'Minecraft',
        name = 'Cut Red Sandstone Slab',
    },
    ['minecraft:purpur_slab'] = {
        mod = 'Minecraft',
        name = 'Purpur Slab',
    },
    ['minecraft:prismarine_slab'] = {
        mod = 'Minecraft',
        name = 'Prismarine Slab',
    },
    ['minecraft:prismarine_brick_slab'] = {
        mod = 'Minecraft',
        name = 'Prismarine Brick Slab',
    },
    ['minecraft:dark_prismarine_slab'] = {
        mod = 'Minecraft',
        name = 'Dark Prismarine Slab',
    },
    ['minecraft:smooth_quartz'] = {
        mod = 'Minecraft',
        name = 'Smooth Quartz Block',
    },
    ['minecraft:smooth_red_sandstone'] = {
        mod = 'Minecraft',
        name = 'Smooth Red Sandstone',
    },
    ['minecraft:smooth_sandstone'] = {
        mod = 'Minecraft',
        name = 'Smooth Sandstone',
    },
    ['minecraft:smooth_stone'] = {
        mod = 'Minecraft',
        name = 'Smooth Stone',
    },
    ['minecraft:bricks'] = {
        mod = 'Minecraft',
        name = 'Bricks',
    },
    ['minecraft:bookshelf'] = {
        mod = 'Minecraft',
        name = 'Bookshelf',
    },
    ['minecraft:mossy_cobblestone'] = {
        mod = 'Minecraft',
        name = 'Mossy Cobblestone',
    },
    ['minecraft:obsidian'] = {
        mod = 'Minecraft',
        name = 'Obsidian',
    },
    ['minecraft:torch'] = {
        mod = 'Minecraft',
        name = 'Torch',
    },
    ['minecraft:end_rod'] = {
        mod = 'Minecraft',
        name = 'End Rod',
    },
    ['minecraft:chorus_plant'] = {
        mod = 'Minecraft',
        name = 'Chorus Plant',
    },
    ['minecraft:chorus_flower'] = {
        mod = 'Minecraft',
        name = 'Chorus Flower',
    },
    ['minecraft:purpur_block'] = {
        mod = 'Minecraft',
        name = 'Purpur Block',
    },
    ['minecraft:purpur_pillar'] = {
        mod = 'Minecraft',
        name = 'Purpur Pillar',
    },
    ['minecraft:purpur_stairs'] = {
        mod = 'Minecraft',
        name = 'Purpur Stairs',
    },
    ['minecraft:spawner'] = {
        mod = 'Minecraft',
        name = 'Spawner',
    },
    ['minecraft:oak_stairs'] = {
        mod = 'Minecraft',
        name = 'Oak Stairs',
    },
    ['minecraft:chest'] = {
        mod = 'Minecraft',
        name = 'Chest',
    },
    ['minecraft:crafting_table'] = {
        mod = 'Minecraft',
        name = 'Crafting Table',
    },
    ['minecraft:farmland'] = {
        mod = 'Minecraft',
        name = 'Farmland',
    },
    ['minecraft:furnace'] = {
        mod = 'Minecraft',
        name = 'Furnace',
    },
    ['minecraft:ladder'] = {
        mod = 'Minecraft',
        name = 'Ladder',
    },
    ['minecraft:cobblestone_stairs'] = {
        mod = 'Minecraft',
        name = 'Cobblestone Stairs',
    },
    ['minecraft:snow'] = {
        mod = 'Minecraft',
        name = 'Snow',
    },
    ['minecraft:ice'] = {
        mod = 'Minecraft',
        name = 'Ice',
    },
    ['minecraft:snow_block'] = {
        mod = 'Minecraft',
        name = 'Snow Block',
    },
    ['minecraft:cactus'] = {
        mod = 'Minecraft',
        name = 'Cactus',
    },
    ['minecraft:clay'] = {
        mod = 'Minecraft',
        name = 'Clay',
    },
    ['minecraft:jukebox'] = {
        mod = 'Minecraft',
        name = 'Jukebox',
    },
    ['minecraft:oak_fence'] = {
        mod = 'Minecraft',
        name = 'Oak Fence',
    },
    ['minecraft:spruce_fence'] = {
        mod = 'Minecraft',
        name = 'Spruce Fence',
    },
    ['minecraft:birch_fence'] = {
        mod = 'Minecraft',
        name = 'Birch Fence',
    },
    ['minecraft:jungle_fence'] = {
        mod = 'Minecraft',
        name = 'Jungle Fence',
    },
    ['minecraft:acacia_fence'] = {
        mod = 'Minecraft',
        name = 'Acacia Fence',
    },
    ['minecraft:dark_oak_fence'] = {
        mod = 'Minecraft',
        name = 'Dark Oak Fence',
    },
    ['minecraft:crimson_fence'] = {
        mod = 'Minecraft',
        name = 'Crimson Fence',
    },
    ['minecraft:warped_fence'] = {
        mod = 'Minecraft',
        name = 'Warped Fence',
    },
    ['minecraft:pumpkin'] = {
        mod = 'Minecraft',
        name = 'Pumpkin',
    },
    ['minecraft:carved_pumpkin'] = {
        mod = 'Minecraft',
        name = 'Carved Pumpkin',
    },
    ['minecraft:jack_o_lantern'] = {
        mod = 'Minecraft',
        name = 'Jack o\'Lantern',
    },
    ['minecraft:netherrack'] = {
        mod = 'Minecraft',
        name = 'Netherrack',
    },
    ['minecraft:soul_sand'] = {
        mod = 'Minecraft',
        name = 'Soul Sand',
    },
    ['minecraft:soul_soil'] = {
        mod = 'Minecraft',
        name = 'Soul Soil',
    },
    ['minecraft:basalt'] = {
        mod = 'Minecraft',
        name = 'Basalt',
    },
    ['minecraft:polished_basalt'] = {
        mod = 'Minecraft',
        name = 'Polished Basalt',
    },
    ['minecraft:smooth_basalt'] = {
        mod = 'Minecraft',
        name = 'Smooth Basalt',
    },
    ['minecraft:soul_torch'] = {
        mod = 'Minecraft',
        name = 'Soul Torch',
    },
    ['minecraft:glowstone'] = {
        mod = 'Minecraft',
        name = 'Glowstone',
    },
    ['minecraft:infested_stone'] = {
        mod = 'Minecraft',
        name = 'Infested Stone',
    },
    ['minecraft:infested_cobblestone'] = {
        mod = 'Minecraft',
        name = 'Infested Cobblestone',
    },
    ['minecraft:infested_stone_bricks'] = {
        mod = 'Minecraft',
        name = 'Infested Stone Bricks',
    },
    ['minecraft:infested_mossy_stone_bricks'] = {
        mod = 'Minecraft',
        name = 'Infested Mossy Stone Bricks',
    },
    ['minecraft:infested_cracked_stone_bricks'] = {
        mod = 'Minecraft',
        name = 'Infested Cracked Stone Bricks',
    },
    ['minecraft:infested_chiseled_stone_bricks'] = {
        mod = 'Minecraft',
        name = 'Infested Chiseled Stone Bricks',
    },
    ['minecraft:infested_deepslate'] = {
        mod = 'Minecraft',
        name = 'Infested Deepslate',
    },
    ['minecraft:stone_bricks'] = {
        mod = 'Minecraft',
        name = 'Stone Bricks',
    },
    ['minecraft:mossy_stone_bricks'] = {
        mod = 'Minecraft',
        name = 'Mossy Stone Bricks',
    },
    ['minecraft:cracked_stone_bricks'] = {
        mod = 'Minecraft',
        name = 'Cracked Stone Bricks',
    },
    ['minecraft:chiseled_stone_bricks'] = {
        mod = 'Minecraft',
        name = 'Chiseled Stone Bricks',
    },
    ['minecraft:deepslate_bricks'] = {
        mod = 'Minecraft',
        name = 'Deepslate Bricks',
    },
    ['minecraft:cracked_deepslate_bricks'] = {
        mod = 'Minecraft',
        name = 'Cracked Deepslate Bricks',
    },
    ['minecraft:deepslate_tiles'] = {
        mod = 'Minecraft',
        name = 'Deepslate Tiles',
    },
    ['minecraft:cracked_deepslate_tiles'] = {
        mod = 'Minecraft',
        name = 'Cracked Deepslate Tiles',
    },
    ['minecraft:chiseled_deepslate'] = {
        mod = 'Minecraft',
        name = 'Chiseled Deepslate',
    },
    ['minecraft:brown_mushroom_block'] = {
        mod = 'Minecraft',
        name = 'Brown Mushroom Block',
    },
    ['minecraft:red_mushroom_block'] = {
        mod = 'Minecraft',
        name = 'Red Mushroom Block',
    },
    ['minecraft:mushroom_stem'] = {
        mod = 'Minecraft',
        name = 'Mushroom Stem',
    },
    ['minecraft:iron_bars'] = {
        mod = 'Minecraft',
        name = 'Iron Bars',
    },
    ['minecraft:chain'] = {
        mod = 'Minecraft',
        name = 'Chain',
    },
    ['minecraft:glass_pane'] = {
        mod = 'Minecraft',
        name = 'Glass Pane',
    },
    ['minecraft:melon'] = {
        mod = 'Minecraft',
        name = 'Melon',
    },
    ['minecraft:vine'] = {
        mod = 'Minecraft',
        name = 'Vines',
    },
    ['minecraft:glow_lichen'] = {
        mod = 'Minecraft',
        name = 'Glow Lichen',
    },
    ['minecraft:brick_stairs'] = {
        mod = 'Minecraft',
        name = 'Brick Stairs',
    },
    ['minecraft:stone_brick_stairs'] = {
        mod = 'Minecraft',
        name = 'Stone Brick Stairs',
    },
    ['minecraft:mycelium'] = {
        mod = 'Minecraft',
        name = 'Mycelium',
    },
    ['minecraft:lily_pad'] = {
        mod = 'Minecraft',
        name = 'Lily Pad',
    },
    ['minecraft:nether_bricks'] = {
        mod = 'Minecraft',
        name = 'Nether Bricks',
    },
    ['minecraft:cracked_nether_bricks'] = {
        mod = 'Minecraft',
        name = 'Cracked Nether Bricks',
    },
    ['minecraft:chiseled_nether_bricks'] = {
        mod = 'Minecraft',
        name = 'Chiseled Nether Bricks',
    },
    ['minecraft:nether_brick_fence'] = {
        mod = 'Minecraft',
        name = 'Nether Brick Fence',
    },
    ['minecraft:nether_brick_stairs'] = {
        mod = 'Minecraft',
        name = 'Nether Brick Stairs',
    },
    ['minecraft:enchanting_table'] = {
        mod = 'Minecraft',
        name = 'Enchanting Table',
    },
    ['minecraft:end_portal_frame'] = {
        mod = 'Minecraft',
        name = 'End Portal Frame',
    },
    ['minecraft:end_stone'] = {
        mod = 'Minecraft',
        name = 'End Stone',
    },
    ['minecraft:end_stone_bricks'] = {
        mod = 'Minecraft',
        name = 'End Stone Bricks',
    },
    ['minecraft:dragon_egg'] = {
        mod = 'Minecraft',
        name = 'Dragon Egg',
    },
    ['minecraft:sandstone_stairs'] = {
        mod = 'Minecraft',
        name = 'Sandstone Stairs',
    },
    ['minecraft:ender_chest'] = {
        mod = 'Minecraft',
        name = 'Ender Chest',
    },
    ['minecraft:emerald_block'] = {
        mod = 'Minecraft',
        name = 'Block of Emerald',
    },
    ['minecraft:spruce_stairs'] = {
        mod = 'Minecraft',
        name = 'Spruce Stairs',
    },
    ['minecraft:birch_stairs'] = {
        mod = 'Minecraft',
        name = 'Birch Stairs',
    },
    ['minecraft:jungle_stairs'] = {
        mod = 'Minecraft',
        name = 'Jungle Stairs',
    },
    ['minecraft:crimson_stairs'] = {
        mod = 'Minecraft',
        name = 'Crimson Stairs',
    },
    ['minecraft:warped_stairs'] = {
        mod = 'Minecraft',
        name = 'Warped Stairs',
    },
    ['minecraft:command_block'] = {
        mod = 'Minecraft',
        name = 'Command Block',
    },
    ['minecraft:beacon'] = {
        mod = 'Minecraft',
        name = 'Beacon',
    },
    ['minecraft:cobblestone_wall'] = {
        mod = 'Minecraft',
        name = 'Cobblestone Wall',
    },
    ['minecraft:mossy_cobblestone_wall'] = {
        mod = 'Minecraft',
        name = 'Mossy Cobblestone Wall',
    },
    ['minecraft:brick_wall'] = {
        mod = 'Minecraft',
        name = 'Brick Wall',
    },
    ['minecraft:prismarine_wall'] = {
        mod = 'Minecraft',
        name = 'Prismarine Wall',
    },
    ['minecraft:red_sandstone_wall'] = {
        mod = 'Minecraft',
        name = 'Red Sandstone Wall',
    },
    ['minecraft:mossy_stone_brick_wall'] = {
        mod = 'Minecraft',
        name = 'Mossy Stone Brick Wall',
    },
    ['minecraft:granite_wall'] = {
        mod = 'Minecraft',
        name = 'Granite Wall',
    },
    ['minecraft:stone_brick_wall'] = {
        mod = 'Minecraft',
        name = 'Stone Brick Wall',
    },
    ['minecraft:nether_brick_wall'] = {
        mod = 'Minecraft',
        name = 'Nether Brick Wall',
    },
    ['minecraft:andesite_wall'] = {
        mod = 'Minecraft',
        name = 'Andesite Wall',
    },
    ['minecraft:red_nether_brick_wall'] = {
        mod = 'Minecraft',
        name = 'Red Nether Brick Wall',
    },
    ['minecraft:sandstone_wall'] = {
        mod = 'Minecraft',
        name = 'Sandstone Wall',
    },
    ['minecraft:end_stone_brick_wall'] = {
        mod = 'Minecraft',
        name = 'End Stone Brick Wall',
    },
    ['minecraft:diorite_wall'] = {
        mod = 'Minecraft',
        name = 'Diorite Wall',
    },
    ['minecraft:blackstone_wall'] = {
        mod = 'Minecraft',
        name = 'Blackstone Wall',
    },
    ['minecraft:polished_blackstone_wall'] = {
        mod = 'Minecraft',
        name = 'Polished Blackstone Wall',
    },
    ['minecraft:polished_blackstone_brick_wall'] = {
        mod = 'Minecraft',
        name = 'Polished Blackstone Brick Wall',
    },
    ['minecraft:cobbled_deepslate_wall'] = {
        mod = 'Minecraft',
        name = 'Cobbled Deepslate Wall',
    },
    ['minecraft:polished_deepslate_wall'] = {
        mod = 'Minecraft',
        name = 'Polished Deepslate Wall',
    },
    ['minecraft:deepslate_brick_wall'] = {
        mod = 'Minecraft',
        name = 'Deepslate Brick Wall',
    },
    ['minecraft:deepslate_tile_wall'] = {
        mod = 'Minecraft',
        name = 'Deepslate Tile Wall',
    },
    ['minecraft:anvil'] = {
        mod = 'Minecraft',
        name = 'Anvil',
    },
    ['minecraft:chipped_anvil'] = {
        mod = 'Minecraft',
        name = 'Chipped Anvil',
    },
    ['minecraft:damaged_anvil'] = {
        mod = 'Minecraft',
        name = 'Damaged Anvil',
    },
    ['minecraft:chiseled_quartz_block'] = {
        mod = 'Minecraft',
        name = 'Chiseled Quartz Block',
    },
    ['minecraft:quartz_block'] = {
        mod = 'Minecraft',
        name = 'Block of Quartz',
    },
    ['minecraft:quartz_bricks'] = {
        mod = 'Minecraft',
        name = 'Quartz Bricks',
    },
    ['minecraft:quartz_pillar'] = {
        mod = 'Minecraft',
        name = 'Quartz Pillar',
    },
    ['minecraft:quartz_stairs'] = {
        mod = 'Minecraft',
        name = 'Quartz Stairs',
    },
    ['minecraft:white_terracotta'] = {
        mod = 'Minecraft',
        name = 'White Terracotta',
    },
    ['minecraft:orange_terracotta'] = {
        mod = 'Minecraft',
        name = 'Orange Terracotta',
    },
    ['minecraft:magenta_terracotta'] = {
        mod = 'Minecraft',
        name = 'Magenta Terracotta',
    },
    ['minecraft:light_blue_terracotta'] = {
        mod = 'Minecraft',
        name = 'Light Blue Terracotta',
    },
    ['minecraft:yellow_terracotta'] = {
        mod = 'Minecraft',
        name = 'Yellow Terracotta',
    },
    ['minecraft:lime_terracotta'] = {
        mod = 'Minecraft',
        name = 'Lime Terracotta',
    },
    ['minecraft:pink_terracotta'] = {
        mod = 'Minecraft',
        name = 'Pink Terracotta',
    },
    ['minecraft:gray_terracotta'] = {
        mod = 'Minecraft',
        name = 'Gray Terracotta',
    },
    ['minecraft:light_gray_terracotta'] = {
        mod = 'Minecraft',
        name = 'Light Gray Terracotta',
    },
    ['minecraft:cyan_terracotta'] = {
        mod = 'Minecraft',
        name = 'Cyan Terracotta',
    },
    ['minecraft:purple_terracotta'] = {
        mod = 'Minecraft',
        name = 'Purple Terracotta',
    },
    ['minecraft:blue_terracotta'] = {
        mod = 'Minecraft',
        name = 'Blue Terracotta',
    },
    ['minecraft:brown_terracotta'] = {
        mod = 'Minecraft',
        name = 'Brown Terracotta',
    },
    ['minecraft:green_terracotta'] = {
        mod = 'Minecraft',
        name = 'Green Terracotta',
    },
    ['minecraft:red_terracotta'] = {
        mod = 'Minecraft',
        name = 'Red Terracotta',
    },
    ['minecraft:black_terracotta'] = {
        mod = 'Minecraft',
        name = 'Black Terracotta',
    },
    ['minecraft:barrier'] = {
        mod = 'Minecraft',
        name = 'Barrier',
    },
    ['minecraft:light'] = {
        mod = 'Minecraft',
        name = 'Light',
    },
    ['minecraft:hay_block'] = {
        mod = 'Minecraft',
        name = 'Hay Bale',
    },
    ['minecraft:white_carpet'] = {
        mod = 'Minecraft',
        name = 'White Carpet',
    },
    ['minecraft:orange_carpet'] = {
        mod = 'Minecraft',
        name = 'Orange Carpet',
    },
    ['minecraft:magenta_carpet'] = {
        mod = 'Minecraft',
        name = 'Magenta Carpet',
    },
    ['minecraft:light_blue_carpet'] = {
        mod = 'Minecraft',
        name = 'Light Blue Carpet',
    },
    ['minecraft:yellow_carpet'] = {
        mod = 'Minecraft',
        name = 'Yellow Carpet',
    },
    ['minecraft:lime_carpet'] = {
        mod = 'Minecraft',
        name = 'Lime Carpet',
    },
    ['minecraft:pink_carpet'] = {
        mod = 'Minecraft',
        name = 'Pink Carpet',
    },
    ['minecraft:gray_carpet'] = {
        mod = 'Minecraft',
        name = 'Gray Carpet',
    },
    ['minecraft:light_gray_carpet'] = {
        mod = 'Minecraft',
        name = 'Light Gray Carpet',
    },
    ['minecraft:cyan_carpet'] = {
        mod = 'Minecraft',
        name = 'Cyan Carpet',
    },
    ['minecraft:purple_carpet'] = {
        mod = 'Minecraft',
        name = 'Purple Carpet',
    },
    ['minecraft:blue_carpet'] = {
        mod = 'Minecraft',
        name = 'Blue Carpet',
    },
    ['minecraft:brown_carpet'] = {
        mod = 'Minecraft',
        name = 'Brown Carpet',
    },
    ['minecraft:green_carpet'] = {
        mod = 'Minecraft',
        name = 'Green Carpet',
    },
    ['minecraft:red_carpet'] = {
        mod = 'Minecraft',
        name = 'Red Carpet',
    },
    ['minecraft:black_carpet'] = {
        mod = 'Minecraft',
        name = 'Black Carpet',
    },
    ['minecraft:terracotta'] = {
        mod = 'Minecraft',
        name = 'Terracotta',
    },
    ['minecraft:packed_ice'] = {
        mod = 'Minecraft',
        name = 'Packed Ice',
    },
    ['minecraft:acacia_stairs'] = {
        mod = 'Minecraft',
        name = 'Acacia Stairs',
    },
    ['minecraft:dark_oak_stairs'] = {
        mod = 'Minecraft',
        name = 'Dark Oak Stairs',
    },
    ['minecraft:dirt_path'] = {
        mod = 'Minecraft',
        name = 'Dirt Path',
    },
    ['minecraft:sunflower'] = {
        mod = 'Minecraft',
        name = 'Sunflower',
    },
    ['minecraft:lilac'] = {
        mod = 'Minecraft',
        name = 'Lilac',
    },
    ['minecraft:rose_bush'] = {
        mod = 'Minecraft',
        name = 'Rose Bush',
    },
    ['minecraft:peony'] = {
        mod = 'Minecraft',
        name = 'Peony',
    },
    ['minecraft:tall_grass'] = {
        mod = 'Minecraft',
        name = 'Tall Grass',
    },
    ['minecraft:large_fern'] = {
        mod = 'Minecraft',
        name = 'Large Fern',
    },
    ['minecraft:white_stained_glass'] = {
        mod = 'Minecraft',
        name = 'White Stained Glass',
    },
    ['minecraft:orange_stained_glass'] = {
        mod = 'Minecraft',
        name = 'Orange Stained Glass',
    },
    ['minecraft:magenta_stained_glass'] = {
        mod = 'Minecraft',
        name = 'Magenta Stained Glass',
    },
    ['minecraft:light_blue_stained_glass'] = {
        mod = 'Minecraft',
        name = 'Light Blue Stained Glass',
    },
    ['minecraft:yellow_stained_glass'] = {
        mod = 'Minecraft',
        name = 'Yellow Stained Glass',
    },
    ['minecraft:lime_stained_glass'] = {
        mod = 'Minecraft',
        name = 'Lime Stained Glass',
    },
    ['minecraft:pink_stained_glass'] = {
        mod = 'Minecraft',
        name = 'Pink Stained Glass',
    },
    ['minecraft:gray_stained_glass'] = {
        mod = 'Minecraft',
        name = 'Gray Stained Glass',
    },
    ['minecraft:light_gray_stained_glass'] = {
        mod = 'Minecraft',
        name = 'Light Gray Stained Glass',
    },
    ['minecraft:cyan_stained_glass'] = {
        mod = 'Minecraft',
        name = 'Cyan Stained Glass',
    },
    ['minecraft:purple_stained_glass'] = {
        mod = 'Minecraft',
        name = 'Purple Stained Glass',
    },
    ['minecraft:blue_stained_glass'] = {
        mod = 'Minecraft',
        name = 'Blue Stained Glass',
    },
    ['minecraft:brown_stained_glass'] = {
        mod = 'Minecraft',
        name = 'Brown Stained Glass',
    },
    ['minecraft:green_stained_glass'] = {
        mod = 'Minecraft',
        name = 'Green Stained Glass',
    },
    ['minecraft:red_stained_glass'] = {
        mod = 'Minecraft',
        name = 'Red Stained Glass',
    },
    ['minecraft:black_stained_glass'] = {
        mod = 'Minecraft',
        name = 'Black Stained Glass',
    },
    ['minecraft:white_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'White Stained Glass Pane',
    },
    ['minecraft:orange_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'Orange Stained Glass Pane',
    },
    ['minecraft:magenta_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'Magenta Stained Glass Pane',
    },
    ['minecraft:light_blue_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'Light Blue Stained Glass Pane',
    },
    ['minecraft:yellow_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'Yellow Stained Glass Pane',
    },
    ['minecraft:lime_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'Lime Stained Glass Pane',
    },
    ['minecraft:pink_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'Pink Stained Glass Pane',
    },
    ['minecraft:gray_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'Gray Stained Glass Pane',
    },
    ['minecraft:light_gray_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'Light Gray Stained Glass Pane',
    },
    ['minecraft:cyan_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'Cyan Stained Glass Pane',
    },
    ['minecraft:purple_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'Purple Stained Glass Pane',
    },
    ['minecraft:blue_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'Blue Stained Glass Pane',
    },
    ['minecraft:brown_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'Brown Stained Glass Pane',
    },
    ['minecraft:green_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'Green Stained Glass Pane',
    },
    ['minecraft:red_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'Red Stained Glass Pane',
    },
    ['minecraft:black_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'Black Stained Glass Pane',
    },
    ['minecraft:prismarine'] = {
        mod = 'Minecraft',
        name = 'Prismarine',
    },
    ['minecraft:prismarine_bricks'] = {
        mod = 'Minecraft',
        name = 'Prismarine Bricks',
    },
    ['minecraft:dark_prismarine'] = {
        mod = 'Minecraft',
        name = 'Dark Prismarine',
    },
    ['minecraft:prismarine_stairs'] = {
        mod = 'Minecraft',
        name = 'Prismarine Stairs',
    },
    ['minecraft:prismarine_brick_stairs'] = {
        mod = 'Minecraft',
        name = 'Prismarine Brick Stairs',
    },
    ['minecraft:dark_prismarine_stairs'] = {
        mod = 'Minecraft',
        name = 'Dark Prismarine Stairs',
    },
    ['minecraft:sea_lantern'] = {
        mod = 'Minecraft',
        name = 'Sea Lantern',
    },
    ['minecraft:red_sandstone'] = {
        mod = 'Minecraft',
        name = 'Red Sandstone',
    },
    ['minecraft:chiseled_red_sandstone'] = {
        mod = 'Minecraft',
        name = 'Chiseled Red Sandstone',
    },
    ['minecraft:cut_red_sandstone'] = {
        mod = 'Minecraft',
        name = 'Cut Red Sandstone',
    },
    ['minecraft:red_sandstone_stairs'] = {
        mod = 'Minecraft',
        name = 'Red Sandstone Stairs',
    },
    ['minecraft:repeating_command_block'] = {
        mod = 'Minecraft',
        name = 'Repeating Command Block',
    },
    ['minecraft:chain_command_block'] = {
        mod = 'Minecraft',
        name = 'Chain Command Block',
    },
    ['minecraft:magma_block'] = {
        mod = 'Minecraft',
        name = 'Magma Block',
    },
    ['minecraft:nether_wart_block'] = {
        mod = 'Minecraft',
        name = 'Nether Wart Block',
    },
    ['minecraft:warped_wart_block'] = {
        mod = 'Minecraft',
        name = 'Warped Wart Block',
    },
    ['minecraft:red_nether_bricks'] = {
        mod = 'Minecraft',
        name = 'Red Nether Bricks',
    },
    ['minecraft:bone_block'] = {
        mod = 'Minecraft',
        name = 'Bone Block',
    },
    ['minecraft:structure_void'] = {
        mod = 'Minecraft',
        name = 'Structure Void',
    },
    ['minecraft:shulker_box'] = {
        mod = 'Minecraft',
        name = 'Shulker Box',
    },
    ['minecraft:white_shulker_box'] = {
        mod = 'Minecraft',
        name = 'White Shulker Box',
    },
    ['minecraft:orange_shulker_box'] = {
        mod = 'Minecraft',
        name = 'Orange Shulker Box',
    },
    ['minecraft:magenta_shulker_box'] = {
        mod = 'Minecraft',
        name = 'Magenta Shulker Box',
    },
    ['minecraft:light_blue_shulker_box'] = {
        mod = 'Minecraft',
        name = 'Light Blue Shulker Box',
    },
    ['minecraft:yellow_shulker_box'] = {
        mod = 'Minecraft',
        name = 'Yellow Shulker Box',
    },
    ['minecraft:lime_shulker_box'] = {
        mod = 'Minecraft',
        name = 'Lime Shulker Box',
    },
    ['minecraft:pink_shulker_box'] = {
        mod = 'Minecraft',
        name = 'Pink Shulker Box',
    },
    ['minecraft:gray_shulker_box'] = {
        mod = 'Minecraft',
        name = 'Gray Shulker Box',
    },
    ['minecraft:light_gray_shulker_box'] = {
        mod = 'Minecraft',
        name = 'Light Gray Shulker Box',
    },
    ['minecraft:cyan_shulker_box'] = {
        mod = 'Minecraft',
        name = 'Cyan Shulker Box',
    },
    ['minecraft:purple_shulker_box'] = {
        mod = 'Minecraft',
        name = 'Purple Shulker Box',
    },
    ['minecraft:blue_shulker_box'] = {
        mod = 'Minecraft',
        name = 'Blue Shulker Box',
    },
    ['minecraft:brown_shulker_box'] = {
        mod = 'Minecraft',
        name = 'Brown Shulker Box',
    },
    ['minecraft:green_shulker_box'] = {
        mod = 'Minecraft',
        name = 'Green Shulker Box',
    },
    ['minecraft:red_shulker_box'] = {
        mod = 'Minecraft',
        name = 'Red Shulker Box',
    },
    ['minecraft:black_shulker_box'] = {
        mod = 'Minecraft',
        name = 'Black Shulker Box',
    },
    ['minecraft:white_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'White Glazed Terracotta',
    },
    ['minecraft:orange_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'Orange Glazed Terracotta',
    },
    ['minecraft:magenta_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'Magenta Glazed Terracotta',
    },
    ['minecraft:light_blue_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'Light Blue Glazed Terracotta',
    },
    ['minecraft:yellow_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'Yellow Glazed Terracotta',
    },
    ['minecraft:lime_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'Lime Glazed Terracotta',
    },
    ['minecraft:pink_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'Pink Glazed Terracotta',
    },
    ['minecraft:gray_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'Gray Glazed Terracotta',
    },
    ['minecraft:light_gray_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'Light Gray Glazed Terracotta',
    },
    ['minecraft:cyan_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'Cyan Glazed Terracotta',
    },
    ['minecraft:purple_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'Purple Glazed Terracotta',
    },
    ['minecraft:blue_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'Blue Glazed Terracotta',
    },
    ['minecraft:brown_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'Brown Glazed Terracotta',
    },
    ['minecraft:green_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'Green Glazed Terracotta',
    },
    ['minecraft:red_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'Red Glazed Terracotta',
    },
    ['minecraft:black_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'Black Glazed Terracotta',
    },
    ['minecraft:white_concrete'] = {
        mod = 'Minecraft',
        name = 'White Concrete',
    },
    ['minecraft:orange_concrete'] = {
        mod = 'Minecraft',
        name = 'Orange Concrete',
    },
    ['minecraft:magenta_concrete'] = {
        mod = 'Minecraft',
        name = 'Magenta Concrete',
    },
    ['minecraft:light_blue_concrete'] = {
        mod = 'Minecraft',
        name = 'Light Blue Concrete',
    },
    ['minecraft:yellow_concrete'] = {
        mod = 'Minecraft',
        name = 'Yellow Concrete',
    },
    ['minecraft:lime_concrete'] = {
        mod = 'Minecraft',
        name = 'Lime Concrete',
    },
    ['minecraft:pink_concrete'] = {
        mod = 'Minecraft',
        name = 'Pink Concrete',
    },
    ['minecraft:gray_concrete'] = {
        mod = 'Minecraft',
        name = 'Gray Concrete',
    },
    ['minecraft:light_gray_concrete'] = {
        mod = 'Minecraft',
        name = 'Light Gray Concrete',
    },
    ['minecraft:cyan_concrete'] = {
        mod = 'Minecraft',
        name = 'Cyan Concrete',
    },
    ['minecraft:purple_concrete'] = {
        mod = 'Minecraft',
        name = 'Purple Concrete',
    },
    ['minecraft:blue_concrete'] = {
        mod = 'Minecraft',
        name = 'Blue Concrete',
    },
    ['minecraft:brown_concrete'] = {
        mod = 'Minecraft',
        name = 'Brown Concrete',
    },
    ['minecraft:green_concrete'] = {
        mod = 'Minecraft',
        name = 'Green Concrete',
    },
    ['minecraft:red_concrete'] = {
        mod = 'Minecraft',
        name = 'Red Concrete',
    },
    ['minecraft:black_concrete'] = {
        mod = 'Minecraft',
        name = 'Black Concrete',
    },
    ['minecraft:white_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'White Concrete Powder',
    },
    ['minecraft:orange_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'Orange Concrete Powder',
    },
    ['minecraft:magenta_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'Magenta Concrete Powder',
    },
    ['minecraft:light_blue_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'Light Blue Concrete Powder',
    },
    ['minecraft:yellow_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'Yellow Concrete Powder',
    },
    ['minecraft:lime_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'Lime Concrete Powder',
    },
    ['minecraft:pink_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'Pink Concrete Powder',
    },
    ['minecraft:gray_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'Gray Concrete Powder',
    },
    ['minecraft:light_gray_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'Light Gray Concrete Powder',
    },
    ['minecraft:cyan_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'Cyan Concrete Powder',
    },
    ['minecraft:purple_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'Purple Concrete Powder',
    },
    ['minecraft:blue_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'Blue Concrete Powder',
    },
    ['minecraft:brown_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'Brown Concrete Powder',
    },
    ['minecraft:green_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'Green Concrete Powder',
    },
    ['minecraft:red_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'Red Concrete Powder',
    },
    ['minecraft:black_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'Black Concrete Powder',
    },
    ['minecraft:turtle_egg'] = {
        mod = 'Minecraft',
        name = 'Turtle Egg',
    },
    ['minecraft:dead_tube_coral_block'] = {
        mod = 'Minecraft',
        name = 'Dead Tube Coral Block',
    },
    ['minecraft:dead_brain_coral_block'] = {
        mod = 'Minecraft',
        name = 'Dead Brain Coral Block',
    },
    ['minecraft:dead_bubble_coral_block'] = {
        mod = 'Minecraft',
        name = 'Dead Bubble Coral Block',
    },
    ['minecraft:dead_fire_coral_block'] = {
        mod = 'Minecraft',
        name = 'Dead Fire Coral Block',
    },
    ['minecraft:dead_horn_coral_block'] = {
        mod = 'Minecraft',
        name = 'Dead Horn Coral Block',
    },
    ['minecraft:tube_coral_block'] = {
        mod = 'Minecraft',
        name = 'Tube Coral Block',
    },
    ['minecraft:brain_coral_block'] = {
        mod = 'Minecraft',
        name = 'Brain Coral Block',
    },
    ['minecraft:bubble_coral_block'] = {
        mod = 'Minecraft',
        name = 'Bubble Coral Block',
    },
    ['minecraft:fire_coral_block'] = {
        mod = 'Minecraft',
        name = 'Fire Coral Block',
    },
    ['minecraft:horn_coral_block'] = {
        mod = 'Minecraft',
        name = 'Horn Coral Block',
    },
    ['minecraft:tube_coral'] = {
        mod = 'Minecraft',
        name = 'Tube Coral',
    },
    ['minecraft:brain_coral'] = {
        mod = 'Minecraft',
        name = 'Brain Coral',
    },
    ['minecraft:bubble_coral'] = {
        mod = 'Minecraft',
        name = 'Bubble Coral',
    },
    ['minecraft:fire_coral'] = {
        mod = 'Minecraft',
        name = 'Fire Coral',
    },
    ['minecraft:horn_coral'] = {
        mod = 'Minecraft',
        name = 'Horn Coral',
    },
    ['minecraft:dead_brain_coral'] = {
        mod = 'Minecraft',
        name = 'Dead Brain Coral',
    },
    ['minecraft:dead_bubble_coral'] = {
        mod = 'Minecraft',
        name = 'Dead Bubble Coral',
    },
    ['minecraft:dead_fire_coral'] = {
        mod = 'Minecraft',
        name = 'Dead Fire Coral',
    },
    ['minecraft:dead_horn_coral'] = {
        mod = 'Minecraft',
        name = 'Dead Horn Coral',
    },
    ['minecraft:dead_tube_coral'] = {
        mod = 'Minecraft',
        name = 'Dead Tube Coral',
    },
    ['minecraft:tube_coral_fan'] = {
        mod = 'Minecraft',
        name = 'Tube Coral Fan',
    },
    ['minecraft:brain_coral_fan'] = {
        mod = 'Minecraft',
        name = 'Brain Coral Fan',
    },
    ['minecraft:bubble_coral_fan'] = {
        mod = 'Minecraft',
        name = 'Bubble Coral Fan',
    },
    ['minecraft:fire_coral_fan'] = {
        mod = 'Minecraft',
        name = 'Fire Coral Fan',
    },
    ['minecraft:horn_coral_fan'] = {
        mod = 'Minecraft',
        name = 'Horn Coral Fan',
    },
    ['minecraft:dead_tube_coral_fan'] = {
        mod = 'Minecraft',
        name = 'Dead Tube Coral Fan',
    },
    ['minecraft:dead_brain_coral_fan'] = {
        mod = 'Minecraft',
        name = 'Dead Brain Coral Fan',
    },
    ['minecraft:dead_bubble_coral_fan'] = {
        mod = 'Minecraft',
        name = 'Dead Bubble Coral Fan',
    },
    ['minecraft:dead_fire_coral_fan'] = {
        mod = 'Minecraft',
        name = 'Dead Fire Coral Fan',
    },
    ['minecraft:dead_horn_coral_fan'] = {
        mod = 'Minecraft',
        name = 'Dead Horn Coral Fan',
    },
    ['minecraft:blue_ice'] = {
        mod = 'Minecraft',
        name = 'Blue Ice',
    },
    ['minecraft:conduit'] = {
        mod = 'Minecraft',
        name = 'Conduit',
    },
    ['minecraft:polished_granite_stairs'] = {
        mod = 'Minecraft',
        name = 'Polished Granite Stairs',
    },
    ['minecraft:smooth_red_sandstone_stairs'] = {
        mod = 'Minecraft',
        name = 'Smooth Red Sandstone Stairs',
    },
    ['minecraft:mossy_stone_brick_stairs'] = {
        mod = 'Minecraft',
        name = 'Mossy Stone Brick Stairs',
    },
    ['minecraft:polished_diorite_stairs'] = {
        mod = 'Minecraft',
        name = 'Polished Diorite Stairs',
    },
    ['minecraft:mossy_cobblestone_stairs'] = {
        mod = 'Minecraft',
        name = 'Mossy Cobblestone Stairs',
    },
    ['minecraft:end_stone_brick_stairs'] = {
        mod = 'Minecraft',
        name = 'End Stone Brick Stairs',
    },
    ['minecraft:stone_stairs'] = {
        mod = 'Minecraft',
        name = 'Stone Stairs',
    },
    ['minecraft:smooth_sandstone_stairs'] = {
        mod = 'Minecraft',
        name = 'Smooth Sandstone Stairs',
    },
    ['minecraft:smooth_quartz_stairs'] = {
        mod = 'Minecraft',
        name = 'Smooth Quartz Stairs',
    },
    ['minecraft:granite_stairs'] = {
        mod = 'Minecraft',
        name = 'Granite Stairs',
    },
    ['minecraft:andesite_stairs'] = {
        mod = 'Minecraft',
        name = 'Andesite Stairs',
    },
    ['minecraft:red_nether_brick_stairs'] = {
        mod = 'Minecraft',
        name = 'Red Nether Brick Stairs',
    },
    ['minecraft:polished_andesite_stairs'] = {
        mod = 'Minecraft',
        name = 'Polished Andesite Stairs',
    },
    ['minecraft:diorite_stairs'] = {
        mod = 'Minecraft',
        name = 'Diorite Stairs',
    },
    ['minecraft:cobbled_deepslate_stairs'] = {
        mod = 'Minecraft',
        name = 'Cobbled Deepslate Stairs',
    },
    ['minecraft:polished_deepslate_stairs'] = {
        mod = 'Minecraft',
        name = 'Polished Deepslate Stairs',
    },
    ['minecraft:deepslate_brick_stairs'] = {
        mod = 'Minecraft',
        name = 'Deepslate Brick Stairs',
    },
    ['minecraft:deepslate_tile_stairs'] = {
        mod = 'Minecraft',
        name = 'Deepslate Tile Stairs',
    },
    ['minecraft:polished_granite_slab'] = {
        mod = 'Minecraft',
        name = 'Polished Granite Slab',
    },
    ['minecraft:smooth_red_sandstone_slab'] = {
        mod = 'Minecraft',
        name = 'Smooth Red Sandstone Slab',
    },
    ['minecraft:mossy_stone_brick_slab'] = {
        mod = 'Minecraft',
        name = 'Mossy Stone Brick Slab',
    },
    ['minecraft:polished_diorite_slab'] = {
        mod = 'Minecraft',
        name = 'Polished Diorite Slab',
    },
    ['minecraft:mossy_cobblestone_slab'] = {
        mod = 'Minecraft',
        name = 'Mossy Cobblestone Slab',
    },
    ['minecraft:end_stone_brick_slab'] = {
        mod = 'Minecraft',
        name = 'End Stone Brick Slab',
    },
    ['minecraft:smooth_sandstone_slab'] = {
        mod = 'Minecraft',
        name = 'Smooth Sandstone Slab',
    },
    ['minecraft:smooth_quartz_slab'] = {
        mod = 'Minecraft',
        name = 'Smooth Quartz Slab',
    },
    ['minecraft:granite_slab'] = {
        mod = 'Minecraft',
        name = 'Granite Slab',
    },
    ['minecraft:andesite_slab'] = {
        mod = 'Minecraft',
        name = 'Andesite Slab',
    },
    ['minecraft:red_nether_brick_slab'] = {
        mod = 'Minecraft',
        name = 'Red Nether Brick Slab',
    },
    ['minecraft:polished_andesite_slab'] = {
        mod = 'Minecraft',
        name = 'Polished Andesite Slab',
    },
    ['minecraft:diorite_slab'] = {
        mod = 'Minecraft',
        name = 'Diorite Slab',
    },
    ['minecraft:cobbled_deepslate_slab'] = {
        mod = 'Minecraft',
        name = 'Cobbled Deepslate Slab',
    },
    ['minecraft:polished_deepslate_slab'] = {
        mod = 'Minecraft',
        name = 'Polished Deepslate Slab',
    },
    ['minecraft:deepslate_brick_slab'] = {
        mod = 'Minecraft',
        name = 'Deepslate Brick Slab',
    },
    ['minecraft:deepslate_tile_slab'] = {
        mod = 'Minecraft',
        name = 'Deepslate Tile Slab',
    },
    ['minecraft:scaffolding'] = {
        mod = 'Minecraft',
        name = 'Scaffolding',
    },
    ['minecraft:redstone'] = {
        mod = 'Minecraft',
        name = 'Redstone Dust',
    },
    ['minecraft:redstone_torch'] = {
        mod = 'Minecraft',
        name = 'Redstone Torch',
    },
    ['minecraft:redstone_block'] = {
        mod = 'Minecraft',
        name = 'Block of Redstone',
    },
    ['minecraft:repeater'] = {
        mod = 'Minecraft',
        name = 'Redstone Repeater',
    },
    ['minecraft:comparator'] = {
        mod = 'Minecraft',
        name = 'Redstone Comparator',
    },
    ['minecraft:piston'] = {
        mod = 'Minecraft',
        name = 'Piston',
    },
    ['minecraft:sticky_piston'] = {
        mod = 'Minecraft',
        name = 'Sticky Piston',
    },
    ['minecraft:slime_block'] = {
        mod = 'Minecraft',
        name = 'Slime Block',
    },
    ['minecraft:honey_block'] = {
        mod = 'Minecraft',
        name = 'Honey Block',
    },
    ['minecraft:observer'] = {
        mod = 'Minecraft',
        name = 'Observer',
    },
    ['minecraft:hopper'] = {
        mod = 'Minecraft',
        name = 'Hopper',
    },
    ['minecraft:dispenser'] = {
        mod = 'Minecraft',
        name = 'Dispenser',
    },
    ['minecraft:dropper'] = {
        mod = 'Minecraft',
        name = 'Dropper',
    },
    ['minecraft:lectern'] = {
        mod = 'Minecraft',
        name = 'Lectern',
    },
    ['minecraft:target'] = {
        mod = 'Minecraft',
        name = 'Target',
    },
    ['minecraft:lever'] = {
        mod = 'Minecraft',
        name = 'Lever',
    },
    ['minecraft:lightning_rod'] = {
        mod = 'Minecraft',
        name = 'Lightning Rod',
    },
    ['minecraft:daylight_detector'] = {
        mod = 'Minecraft',
        name = 'Daylight Detector',
    },
    ['minecraft:sculk_sensor'] = {
        mod = 'Minecraft',
        name = 'Sculk Sensor',
    },
    ['minecraft:tripwire_hook'] = {
        mod = 'Minecraft',
        name = 'Tripwire Hook',
    },
    ['minecraft:trapped_chest'] = {
        mod = 'Minecraft',
        name = 'Trapped Chest',
    },
    ['minecraft:tnt'] = {
        mod = 'Minecraft',
        name = 'TNT',
    },
    ['minecraft:redstone_lamp'] = {
        mod = 'Minecraft',
        name = 'Redstone Lamp',
    },
    ['minecraft:note_block'] = {
        mod = 'Minecraft',
        name = 'Note Block',
    },
    ['minecraft:stone_button'] = {
        mod = 'Minecraft',
        name = 'Stone Button',
    },
    ['minecraft:polished_blackstone_button'] = {
        mod = 'Minecraft',
        name = 'Polished Blackstone Button',
    },
    ['minecraft:oak_button'] = {
        mod = 'Minecraft',
        name = 'Oak Button',
    },
    ['minecraft:spruce_button'] = {
        mod = 'Minecraft',
        name = 'Spruce Button',
    },
    ['minecraft:birch_button'] = {
        mod = 'Minecraft',
        name = 'Birch Button',
    },
    ['minecraft:jungle_button'] = {
        mod = 'Minecraft',
        name = 'Jungle Button',
    },
    ['minecraft:acacia_button'] = {
        mod = 'Minecraft',
        name = 'Acacia Button',
    },
    ['minecraft:dark_oak_button'] = {
        mod = 'Minecraft',
        name = 'Dark Oak Button',
    },
    ['minecraft:crimson_button'] = {
        mod = 'Minecraft',
        name = 'Crimson Button',
    },
    ['minecraft:warped_button'] = {
        mod = 'Minecraft',
        name = 'Warped Button',
    },
    ['minecraft:stone_pressure_plate'] = {
        mod = 'Minecraft',
        name = 'Stone Pressure Plate',
    },
    ['minecraft:polished_blackstone_pressure_plate'] = {
        mod = 'Minecraft',
        name = 'Polished Blackstone Pressure Plate',
    },
    ['minecraft:light_weighted_pressure_plate'] = {
        mod = 'Minecraft',
        name = 'Light Weighted Pressure Plate',
    },
    ['minecraft:heavy_weighted_pressure_plate'] = {
        mod = 'Minecraft',
        name = 'Heavy Weighted Pressure Plate',
    },
    ['minecraft:oak_pressure_plate'] = {
        mod = 'Minecraft',
        name = 'Oak Pressure Plate',
    },
    ['minecraft:spruce_pressure_plate'] = {
        mod = 'Minecraft',
        name = 'Spruce Pressure Plate',
    },
    ['minecraft:birch_pressure_plate'] = {
        mod = 'Minecraft',
        name = 'Birch Pressure Plate',
    },
    ['minecraft:jungle_pressure_plate'] = {
        mod = 'Minecraft',
        name = 'Jungle Pressure Plate',
    },
    ['minecraft:acacia_pressure_plate'] = {
        mod = 'Minecraft',
        name = 'Acacia Pressure Plate',
    },
    ['minecraft:dark_oak_pressure_plate'] = {
        mod = 'Minecraft',
        name = 'Dark Oak Pressure Plate',
    },
    ['minecraft:crimson_pressure_plate'] = {
        mod = 'Minecraft',
        name = 'Crimson Pressure Plate',
    },
    ['minecraft:warped_pressure_plate'] = {
        mod = 'Minecraft',
        name = 'Warped Pressure Plate',
    },
    ['minecraft:iron_door'] = {
        mod = 'Minecraft',
        name = 'Iron Door',
    },
    ['minecraft:oak_door'] = {
        mod = 'Minecraft',
        name = 'Oak Door',
    },
    ['minecraft:spruce_door'] = {
        mod = 'Minecraft',
        name = 'Spruce Door',
    },
    ['minecraft:birch_door'] = {
        mod = 'Minecraft',
        name = 'Birch Door',
    },
    ['minecraft:jungle_door'] = {
        mod = 'Minecraft',
        name = 'Jungle Door',
    },
    ['minecraft:acacia_door'] = {
        mod = 'Minecraft',
        name = 'Acacia Door',
    },
    ['minecraft:dark_oak_door'] = {
        mod = 'Minecraft',
        name = 'Dark Oak Door',
    },
    ['minecraft:crimson_door'] = {
        mod = 'Minecraft',
        name = 'Crimson Door',
    },
    ['minecraft:warped_door'] = {
        mod = 'Minecraft',
        name = 'Warped Door',
    },
    ['minecraft:iron_trapdoor'] = {
        mod = 'Minecraft',
        name = 'Iron Trapdoor',
    },
    ['minecraft:oak_trapdoor'] = {
        mod = 'Minecraft',
        name = 'Oak Trapdoor',
    },
    ['minecraft:spruce_trapdoor'] = {
        mod = 'Minecraft',
        name = 'Spruce Trapdoor',
    },
    ['minecraft:birch_trapdoor'] = {
        mod = 'Minecraft',
        name = 'Birch Trapdoor',
    },
    ['minecraft:jungle_trapdoor'] = {
        mod = 'Minecraft',
        name = 'Jungle Trapdoor',
    },
    ['minecraft:acacia_trapdoor'] = {
        mod = 'Minecraft',
        name = 'Acacia Trapdoor',
    },
    ['minecraft:dark_oak_trapdoor'] = {
        mod = 'Minecraft',
        name = 'Dark Oak Trapdoor',
    },
    ['minecraft:crimson_trapdoor'] = {
        mod = 'Minecraft',
        name = 'Crimson Trapdoor',
    },
    ['minecraft:warped_trapdoor'] = {
        mod = 'Minecraft',
        name = 'Warped Trapdoor',
    },
    ['minecraft:oak_fence_gate'] = {
        mod = 'Minecraft',
        name = 'Oak Fence Gate',
    },
    ['minecraft:spruce_fence_gate'] = {
        mod = 'Minecraft',
        name = 'Spruce Fence Gate',
    },
    ['minecraft:birch_fence_gate'] = {
        mod = 'Minecraft',
        name = 'Birch Fence Gate',
    },
    ['minecraft:jungle_fence_gate'] = {
        mod = 'Minecraft',
        name = 'Jungle Fence Gate',
    },
    ['minecraft:acacia_fence_gate'] = {
        mod = 'Minecraft',
        name = 'Acacia Fence Gate',
    },
    ['minecraft:dark_oak_fence_gate'] = {
        mod = 'Minecraft',
        name = 'Dark Oak Fence Gate',
    },
    ['minecraft:crimson_fence_gate'] = {
        mod = 'Minecraft',
        name = 'Crimson Fence Gate',
    },
    ['minecraft:warped_fence_gate'] = {
        mod = 'Minecraft',
        name = 'Warped Fence Gate',
    },
    ['minecraft:powered_rail'] = {
        mod = 'Minecraft',
        name = 'Powered Rail',
    },
    ['minecraft:detector_rail'] = {
        mod = 'Minecraft',
        name = 'Detector Rail',
    },
    ['minecraft:rail'] = {
        mod = 'Minecraft',
        name = 'Rail',
    },
    ['minecraft:activator_rail'] = {
        mod = 'Minecraft',
        name = 'Activator Rail',
    },
    ['minecraft:saddle'] = {
        mod = 'Minecraft',
        name = 'Saddle',
    },
    ['minecraft:minecart'] = {
        mod = 'Minecraft',
        name = 'Minecart',
    },
    ['minecraft:chest_minecart'] = {
        mod = 'Minecraft',
        name = 'Minecart with Chest',
    },
    ['minecraft:furnace_minecart'] = {
        mod = 'Minecraft',
        name = 'Minecart with Furnace',
    },
    ['minecraft:tnt_minecart'] = {
        mod = 'Minecraft',
        name = 'Minecart with TNT',
    },
    ['minecraft:hopper_minecart'] = {
        mod = 'Minecraft',
        name = 'Minecart with Hopper',
    },
    ['minecraft:carrot_on_a_stick'] = {
        mod = 'Minecraft',
        name = 'Carrot on a Stick',
    },
    ['minecraft:warped_fungus_on_a_stick'] = {
        mod = 'Minecraft',
        name = 'Warped Fungus on a Stick',
    },
    ['minecraft:elytra'] = {
        mod = 'Minecraft',
        name = 'Elytra',
    },
    ['minecraft:oak_boat'] = {
        mod = 'Minecraft',
        name = 'Oak Boat',
    },
    ['minecraft:spruce_boat'] = {
        mod = 'Minecraft',
        name = 'Spruce Boat',
    },
    ['minecraft:birch_boat'] = {
        mod = 'Minecraft',
        name = 'Birch Boat',
    },
    ['minecraft:jungle_boat'] = {
        mod = 'Minecraft',
        name = 'Jungle Boat',
    },
    ['minecraft:acacia_boat'] = {
        mod = 'Minecraft',
        name = 'Acacia Boat',
    },
    ['minecraft:dark_oak_boat'] = {
        mod = 'Minecraft',
        name = 'Dark Oak Boat',
    },
    ['minecraft:structure_block'] = {
        mod = 'Minecraft',
        name = 'Structure Block',
    },
    ['minecraft:jigsaw'] = {
        mod = 'Minecraft',
        name = 'Jigsaw Block',
    },
    ['minecraft:turtle_helmet'] = {
        mod = 'Minecraft',
        name = 'Turtle Shell',
    },
    ['minecraft:scute'] = {
        mod = 'Minecraft',
        name = 'Scute',
    },
    ['minecraft:flint_and_steel'] = {
        mod = 'Minecraft',
        name = 'Flint and Steel',
    },
    ['minecraft:apple'] = {
        mod = 'Minecraft',
        name = 'Apple',
    },
    ['minecraft:bow'] = {
        mod = 'Minecraft',
        name = 'Bow',
    },
    ['minecraft:arrow'] = {
        mod = 'Minecraft',
        name = 'Arrow',
    },
    ['minecraft:coal'] = {
        mod = 'Minecraft',
        name = 'Coal',
    },
    ['minecraft:charcoal'] = {
        mod = 'Minecraft',
        name = 'Charcoal',
    },
    ['minecraft:diamond'] = {
        mod = 'Minecraft',
        name = 'Diamond',
    },
    ['minecraft:emerald'] = {
        mod = 'Minecraft',
        name = 'Emerald',
    },
    ['minecraft:lapis_lazuli'] = {
        mod = 'Minecraft',
        name = 'Lapis Lazuli',
    },
    ['minecraft:quartz'] = {
        mod = 'Minecraft',
        name = 'Nether Quartz',
    },
    ['minecraft:amethyst_shard'] = {
        mod = 'Minecraft',
        name = 'Amethyst Shard',
    },
    ['minecraft:raw_iron'] = {
        mod = 'Minecraft',
        name = 'Raw Iron',
    },
    ['minecraft:iron_ingot'] = {
        mod = 'Minecraft',
        name = 'Iron Ingot',
    },
    ['minecraft:raw_copper'] = {
        mod = 'Minecraft',
        name = 'Raw Copper',
    },
    ['minecraft:copper_ingot'] = {
        mod = 'Minecraft',
        name = 'Copper Ingot',
    },
    ['minecraft:raw_gold'] = {
        mod = 'Minecraft',
        name = 'Raw Gold',
    },
    ['minecraft:gold_ingot'] = {
        mod = 'Minecraft',
        name = 'Gold Ingot',
    },
    ['minecraft:netherite_ingot'] = {
        mod = 'Minecraft',
        name = 'Netherite Ingot',
    },
    ['minecraft:netherite_scrap'] = {
        mod = 'Minecraft',
        name = 'Netherite Scrap',
    },
    ['minecraft:wooden_sword'] = {
        mod = 'Minecraft',
        name = 'Wooden Sword',
    },
    ['minecraft:wooden_shovel'] = {
        mod = 'Minecraft',
        name = 'Wooden Shovel',
    },
    ['minecraft:wooden_pickaxe'] = {
        mod = 'Minecraft',
        name = 'Wooden Pickaxe',
    },
    ['minecraft:wooden_axe'] = {
        mod = 'Minecraft',
        name = 'Wooden Axe',
    },
    ['minecraft:wooden_hoe'] = {
        mod = 'Minecraft',
        name = 'Wooden Hoe',
    },
    ['minecraft:stone_sword'] = {
        mod = 'Minecraft',
        name = 'Stone Sword',
    },
    ['minecraft:stone_shovel'] = {
        mod = 'Minecraft',
        name = 'Stone Shovel',
    },
    ['minecraft:stone_pickaxe'] = {
        mod = 'Minecraft',
        name = 'Stone Pickaxe',
    },
    ['minecraft:stone_axe'] = {
        mod = 'Minecraft',
        name = 'Stone Axe',
    },
    ['minecraft:stone_hoe'] = {
        mod = 'Minecraft',
        name = 'Stone Hoe',
    },
    ['minecraft:golden_sword'] = {
        mod = 'Minecraft',
        name = 'Golden Sword',
    },
    ['minecraft:golden_shovel'] = {
        mod = 'Minecraft',
        name = 'Golden Shovel',
    },
    ['minecraft:golden_pickaxe'] = {
        mod = 'Minecraft',
        name = 'Golden Pickaxe',
    },
    ['minecraft:golden_axe'] = {
        mod = 'Minecraft',
        name = 'Golden Axe',
    },
    ['minecraft:golden_hoe'] = {
        mod = 'Minecraft',
        name = 'Golden Hoe',
    },
    ['minecraft:iron_sword'] = {
        mod = 'Minecraft',
        name = 'Iron Sword',
    },
    ['minecraft:iron_shovel'] = {
        mod = 'Minecraft',
        name = 'Iron Shovel',
    },
    ['minecraft:iron_pickaxe'] = {
        mod = 'Minecraft',
        name = 'Iron Pickaxe',
    },
    ['minecraft:iron_axe'] = {
        mod = 'Minecraft',
        name = 'Iron Axe',
    },
    ['minecraft:iron_hoe'] = {
        mod = 'Minecraft',
        name = 'Iron Hoe',
    },
    ['minecraft:diamond_sword'] = {
        mod = 'Minecraft',
        name = 'Diamond Sword',
    },
    ['minecraft:diamond_shovel'] = {
        mod = 'Minecraft',
        name = 'Diamond Shovel',
    },
    ['minecraft:diamond_pickaxe'] = {
        mod = 'Minecraft',
        name = 'Diamond Pickaxe',
    },
    ['minecraft:diamond_axe'] = {
        mod = 'Minecraft',
        name = 'Diamond Axe',
    },
    ['minecraft:diamond_hoe'] = {
        mod = 'Minecraft',
        name = 'Diamond Hoe',
    },
    ['minecraft:netherite_sword'] = {
        mod = 'Minecraft',
        name = 'Netherite Sword',
    },
    ['minecraft:netherite_shovel'] = {
        mod = 'Minecraft',
        name = 'Netherite Shovel',
    },
    ['minecraft:netherite_pickaxe'] = {
        mod = 'Minecraft',
        name = 'Netherite Pickaxe',
    },
    ['minecraft:netherite_axe'] = {
        mod = 'Minecraft',
        name = 'Netherite Axe',
    },
    ['minecraft:netherite_hoe'] = {
        mod = 'Minecraft',
        name = 'Netherite Hoe',
    },
    ['minecraft:stick'] = {
        mod = 'Minecraft',
        name = 'Stick',
    },
    ['minecraft:bowl'] = {
        mod = 'Minecraft',
        name = 'Bowl',
    },
    ['minecraft:mushroom_stew'] = {
        mod = 'Minecraft',
        name = 'Mushroom Stew',
    },
    ['minecraft:string'] = {
        mod = 'Minecraft',
        name = 'String',
    },
    ['minecraft:feather'] = {
        mod = 'Minecraft',
        name = 'Feather',
    },
    ['minecraft:gunpowder'] = {
        mod = 'Minecraft',
        name = 'Gunpowder',
    },
    ['minecraft:wheat_seeds'] = {
        mod = 'Minecraft',
        name = 'Wheat Seeds',
    },
    ['minecraft:wheat'] = {
        mod = 'Minecraft',
        name = 'Wheat',
    },
    ['minecraft:bread'] = {
        mod = 'Minecraft',
        name = 'Bread',
    },
    ['minecraft:leather_helmet'] = {
        mod = 'Minecraft',
        name = 'Leather Cap',
    },
    ['minecraft:leather_chestplate'] = {
        mod = 'Minecraft',
        name = 'Leather Tunic',
    },
    ['minecraft:leather_leggings'] = {
        mod = 'Minecraft',
        name = 'Leather Pants',
    },
    ['minecraft:leather_boots'] = {
        mod = 'Minecraft',
        name = 'Leather Boots',
    },
    ['minecraft:chainmail_helmet'] = {
        mod = 'Minecraft',
        name = 'Chainmail Helmet',
    },
    ['minecraft:chainmail_chestplate'] = {
        mod = 'Minecraft',
        name = 'Chainmail Chestplate',
    },
    ['minecraft:chainmail_leggings'] = {
        mod = 'Minecraft',
        name = 'Chainmail Leggings',
    },
    ['minecraft:chainmail_boots'] = {
        mod = 'Minecraft',
        name = 'Chainmail Boots',
    },
    ['minecraft:iron_helmet'] = {
        mod = 'Minecraft',
        name = 'Iron Helmet',
    },
    ['minecraft:iron_chestplate'] = {
        mod = 'Minecraft',
        name = 'Iron Chestplate',
    },
    ['minecraft:iron_leggings'] = {
        mod = 'Minecraft',
        name = 'Iron Leggings',
    },
    ['minecraft:iron_boots'] = {
        mod = 'Minecraft',
        name = 'Iron Boots',
    },
    ['minecraft:diamond_helmet'] = {
        mod = 'Minecraft',
        name = 'Diamond Helmet',
    },
    ['minecraft:diamond_chestplate'] = {
        mod = 'Minecraft',
        name = 'Diamond Chestplate',
    },
    ['minecraft:diamond_leggings'] = {
        mod = 'Minecraft',
        name = 'Diamond Leggings',
    },
    ['minecraft:diamond_boots'] = {
        mod = 'Minecraft',
        name = 'Diamond Boots',
    },
    ['minecraft:golden_helmet'] = {
        mod = 'Minecraft',
        name = 'Golden Helmet',
    },
    ['minecraft:golden_chestplate'] = {
        mod = 'Minecraft',
        name = 'Golden Chestplate',
    },
    ['minecraft:golden_leggings'] = {
        mod = 'Minecraft',
        name = 'Golden Leggings',
    },
    ['minecraft:golden_boots'] = {
        mod = 'Minecraft',
        name = 'Golden Boots',
    },
    ['minecraft:netherite_helmet'] = {
        mod = 'Minecraft',
        name = 'Netherite Helmet',
    },
    ['minecraft:netherite_chestplate'] = {
        mod = 'Minecraft',
        name = 'Netherite Chestplate',
    },
    ['minecraft:netherite_leggings'] = {
        mod = 'Minecraft',
        name = 'Netherite Leggings',
    },
    ['minecraft:netherite_boots'] = {
        mod = 'Minecraft',
        name = 'Netherite Boots',
    },
    ['minecraft:flint'] = {
        mod = 'Minecraft',
        name = 'Flint',
    },
    ['minecraft:porkchop'] = {
        mod = 'Minecraft',
        name = 'Raw Porkchop',
    },
    ['minecraft:cooked_porkchop'] = {
        mod = 'Minecraft',
        name = 'Cooked Porkchop',
    },
    ['minecraft:painting'] = {
        mod = 'Minecraft',
        name = 'Painting',
    },
    ['minecraft:golden_apple'] = {
        mod = 'Minecraft',
        name = 'Golden Apple',
    },
    ['minecraft:enchanted_golden_apple'] = {
        mod = 'Minecraft',
        name = 'Enchanted Golden Apple',
    },
    ['minecraft:oak_sign'] = {
        mod = 'Minecraft',
        name = 'Oak Sign',
    },
    ['minecraft:spruce_sign'] = {
        mod = 'Minecraft',
        name = 'Spruce Sign',
    },
    ['minecraft:birch_sign'] = {
        mod = 'Minecraft',
        name = 'Birch Sign',
    },
    ['minecraft:jungle_sign'] = {
        mod = 'Minecraft',
        name = 'Jungle Sign',
    },
    ['minecraft:acacia_sign'] = {
        mod = 'Minecraft',
        name = 'Acacia Sign',
    },
    ['minecraft:dark_oak_sign'] = {
        mod = 'Minecraft',
        name = 'Dark Oak Sign',
    },
    ['minecraft:crimson_sign'] = {
        mod = 'Minecraft',
        name = 'Crimson Sign',
    },
    ['minecraft:warped_sign'] = {
        mod = 'Minecraft',
        name = 'Warped Sign',
    },
    ['minecraft:bucket'] = {
        mod = 'Minecraft',
        name = 'Bucket',
    },
    ['minecraft:water_bucket'] = {
        mod = 'Minecraft',
        name = 'Water Bucket',
    },
    ['minecraft:lava_bucket'] = {
        mod = 'Minecraft',
        name = 'Lava Bucket',
        kubeTooltip = { '&7Shift-Right-click the Drawer Slot to make that slot &cvoid excess items&7.' },
    },
    ['minecraft:powder_snow_bucket'] = {
        mod = 'Minecraft',
        name = 'Powder Snow Bucket',
    },
    ['minecraft:snowball'] = {
        mod = 'Minecraft',
        name = 'Snowball',
    },
    ['minecraft:leather'] = {
        mod = 'Minecraft',
        name = 'Leather',
    },
    ['minecraft:milk_bucket'] = {
        mod = 'Minecraft',
        name = 'Milk Bucket',
    },
    ['minecraft:pufferfish_bucket'] = {
        mod = 'Minecraft',
        name = 'Bucket of Pufferfish',
    },
    ['minecraft:salmon_bucket'] = {
        mod = 'Minecraft',
        name = 'Bucket of Salmon',
    },
    ['minecraft:cod_bucket'] = {
        mod = 'Minecraft',
        name = 'Bucket of Cod',
    },
    ['minecraft:tropical_fish_bucket'] = {
        mod = 'Minecraft',
        name = 'Bucket of Tropical Fish',
    },
    ['minecraft:axolotl_bucket'] = {
        mod = 'Minecraft',
        name = 'Bucket of Axolotl',
    },
    ['minecraft:brick'] = {
        mod = 'Minecraft',
        name = 'Brick',
    },
    ['minecraft:clay_ball'] = {
        mod = 'Minecraft',
        name = 'Clay Ball',
    },
    ['minecraft:dried_kelp_block'] = {
        mod = 'Minecraft',
        name = 'Dried Kelp Block',
    },
    ['minecraft:paper'] = {
        mod = 'Minecraft',
        name = 'Paper',
    },
    ['minecraft:book'] = {
        mod = 'Minecraft',
        name = 'Book',
    },
    ['minecraft:slime_ball'] = {
        mod = 'Minecraft',
        name = 'Slimeball',
    },
    ['minecraft:egg'] = {
        mod = 'Minecraft',
        name = 'Egg',
    },
    ['minecraft:compass'] = {
        mod = 'Minecraft',
        name = 'Compass',
    },
    ['minecraft:bundle'] = {
        mod = 'Minecraft',
        name = 'Bundle',
    },
    ['minecraft:fishing_rod'] = {
        mod = 'Minecraft',
        name = 'Fishing Rod',
    },
    ['minecraft:clock'] = {
        mod = 'Minecraft',
        name = 'Clock',
    },
    ['minecraft:spyglass'] = {
        mod = 'Minecraft',
        name = 'Spyglass',
    },
    ['minecraft:glowstone_dust'] = {
        mod = 'Minecraft',
        name = 'Glowstone Dust',
    },
    ['minecraft:cod'] = {
        mod = 'Minecraft',
        name = 'Raw Cod',
    },
    ['minecraft:salmon'] = {
        mod = 'Minecraft',
        name = 'Raw Salmon',
    },
    ['minecraft:tropical_fish'] = {
        mod = 'Minecraft',
        name = 'Tropical Fish',
    },
    ['minecraft:pufferfish'] = {
        mod = 'Minecraft',
        name = 'Pufferfish',
    },
    ['minecraft:cooked_cod'] = {
        mod = 'Minecraft',
        name = 'Cooked Cod',
    },
    ['minecraft:cooked_salmon'] = {
        mod = 'Minecraft',
        name = 'Cooked Salmon',
    },
    ['minecraft:ink_sac'] = {
        mod = 'Minecraft',
        name = 'Ink Sac',
    },
    ['minecraft:glow_ink_sac'] = {
        mod = 'Minecraft',
        name = 'Glow Ink Sac',
    },
    ['minecraft:cocoa_beans'] = {
        mod = 'Minecraft',
        name = 'Cocoa Beans',
    },
    ['minecraft:white_dye'] = {
        mod = 'Minecraft',
        name = 'White Dye',
    },
    ['minecraft:orange_dye'] = {
        mod = 'Minecraft',
        name = 'Orange Dye',
    },
    ['minecraft:magenta_dye'] = {
        mod = 'Minecraft',
        name = 'Magenta Dye',
    },
    ['minecraft:light_blue_dye'] = {
        mod = 'Minecraft',
        name = 'Light Blue Dye',
    },
    ['minecraft:yellow_dye'] = {
        mod = 'Minecraft',
        name = 'Yellow Dye',
    },
    ['minecraft:lime_dye'] = {
        mod = 'Minecraft',
        name = 'Lime Dye',
    },
    ['minecraft:pink_dye'] = {
        mod = 'Minecraft',
        name = 'Pink Dye',
    },
    ['minecraft:gray_dye'] = {
        mod = 'Minecraft',
        name = 'Gray Dye',
    },
    ['minecraft:light_gray_dye'] = {
        mod = 'Minecraft',
        name = 'Light Gray Dye',
    },
    ['minecraft:cyan_dye'] = {
        mod = 'Minecraft',
        name = 'Cyan Dye',
    },
    ['minecraft:purple_dye'] = {
        mod = 'Minecraft',
        name = 'Purple Dye',
    },
    ['minecraft:blue_dye'] = {
        mod = 'Minecraft',
        name = 'Blue Dye',
    },
    ['minecraft:brown_dye'] = {
        mod = 'Minecraft',
        name = 'Brown Dye',
    },
    ['minecraft:green_dye'] = {
        mod = 'Minecraft',
        name = 'Green Dye',
    },
    ['minecraft:red_dye'] = {
        mod = 'Minecraft',
        name = 'Red Dye',
    },
    ['minecraft:black_dye'] = {
        mod = 'Minecraft',
        name = 'Black Dye',
        kubeTooltip = { '&7Shift-Right-click the Drawer Slot to &fhide the label&7.' },
    },
    ['minecraft:bone_meal'] = {
        mod = 'Minecraft',
        name = 'Bone Meal',
    },
    ['minecraft:bone'] = {
        mod = 'Minecraft',
        name = 'Bone',
    },
    ['minecraft:sugar'] = {
        mod = 'Minecraft',
        name = 'Sugar',
    },
    ['minecraft:cake'] = {
        mod = 'Minecraft',
        name = 'Cake',
    },
    ['minecraft:white_bed'] = {
        mod = 'Minecraft',
        name = 'White Bed',
    },
    ['minecraft:orange_bed'] = {
        mod = 'Minecraft',
        name = 'Orange Bed',
    },
    ['minecraft:magenta_bed'] = {
        mod = 'Minecraft',
        name = 'Magenta Bed',
    },
    ['minecraft:light_blue_bed'] = {
        mod = 'Minecraft',
        name = 'Light Blue Bed',
    },
    ['minecraft:yellow_bed'] = {
        mod = 'Minecraft',
        name = 'Yellow Bed',
    },
    ['minecraft:lime_bed'] = {
        mod = 'Minecraft',
        name = 'Lime Bed',
    },
    ['minecraft:pink_bed'] = {
        mod = 'Minecraft',
        name = 'Pink Bed',
    },
    ['minecraft:gray_bed'] = {
        mod = 'Minecraft',
        name = 'Gray Bed',
    },
    ['minecraft:light_gray_bed'] = {
        mod = 'Minecraft',
        name = 'Light Gray Bed',
    },
    ['minecraft:cyan_bed'] = {
        mod = 'Minecraft',
        name = 'Cyan Bed',
    },
    ['minecraft:purple_bed'] = {
        mod = 'Minecraft',
        name = 'Purple Bed',
    },
    ['minecraft:blue_bed'] = {
        mod = 'Minecraft',
        name = 'Blue Bed',
    },
    ['minecraft:brown_bed'] = {
        mod = 'Minecraft',
        name = 'Brown Bed',
    },
    ['minecraft:green_bed'] = {
        mod = 'Minecraft',
        name = 'Green Bed',
    },
    ['minecraft:red_bed'] = {
        mod = 'Minecraft',
        name = 'Red Bed',
    },
    ['minecraft:black_bed'] = {
        mod = 'Minecraft',
        name = 'Black Bed',
    },
    ['minecraft:cookie'] = {
        mod = 'Minecraft',
        name = 'Cookie',
    },
    ['minecraft:filled_map'] = {
        mod = 'Minecraft',
        name = 'Map',
    },
    ['minecraft:shears'] = {
        mod = 'Minecraft',
        name = 'Shears',
    },
    ['minecraft:melon_slice'] = {
        mod = 'Minecraft',
        name = 'Melon Slice',
    },
    ['minecraft:dried_kelp'] = {
        mod = 'Minecraft',
        name = 'Dried Kelp',
    },
    ['minecraft:pumpkin_seeds'] = {
        mod = 'Minecraft',
        name = 'Pumpkin Seeds',
    },
    ['minecraft:melon_seeds'] = {
        mod = 'Minecraft',
        name = 'Melon Seeds',
    },
    ['minecraft:beef'] = {
        mod = 'Minecraft',
        name = 'Raw Beef',
    },
    ['minecraft:cooked_beef'] = {
        mod = 'Minecraft',
        name = 'Steak',
    },
    ['minecraft:chicken'] = {
        mod = 'Minecraft',
        name = 'Raw Chicken',
    },
    ['minecraft:cooked_chicken'] = {
        mod = 'Minecraft',
        name = 'Cooked Chicken',
    },
    ['minecraft:rotten_flesh'] = {
        mod = 'Minecraft',
        name = 'Rotten Flesh',
    },
    ['minecraft:ender_pearl'] = {
        mod = 'Minecraft',
        name = 'Ender Pearl',
    },
    ['minecraft:blaze_rod'] = {
        mod = 'Minecraft',
        name = 'Blaze Rod',
    },
    ['minecraft:ghast_tear'] = {
        mod = 'Minecraft',
        name = 'Ghast Tear',
    },
    ['minecraft:gold_nugget'] = {
        mod = 'Minecraft',
        name = 'Gold Nugget',
    },
    ['minecraft:nether_wart'] = {
        mod = 'Minecraft',
        name = 'Nether Wart',
    },
    ['minecraft:potion'] = {
        mod = 'Minecraft',
        name = 'Potion',
    },
    ['minecraft:glass_bottle'] = {
        mod = 'Minecraft',
        name = 'Glass Bottle',
    },
    ['minecraft:spider_eye'] = {
        mod = 'Minecraft',
        name = 'Spider Eye',
    },
    ['minecraft:fermented_spider_eye'] = {
        mod = 'Minecraft',
        name = 'Fermented Spider Eye',
    },
    ['minecraft:blaze_powder'] = {
        mod = 'Minecraft',
        name = 'Blaze Powder',
    },
    ['minecraft:magma_cream'] = {
        mod = 'Minecraft',
        name = 'Magma Cream',
    },
    ['minecraft:brewing_stand'] = {
        mod = 'Minecraft',
        name = 'Brewing Stand',
    },
    ['minecraft:cauldron'] = {
        mod = 'Minecraft',
        name = 'Cauldron',
    },
    ['minecraft:ender_eye'] = {
        mod = 'Minecraft',
        name = 'Eye of Ender',
    },
    ['minecraft:glistering_melon_slice'] = {
        mod = 'Minecraft',
        name = 'Glistering Melon Slice',
    },
    ['minecraft:axolotl_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Axolotl Spawn Egg',
    },
    ['minecraft:bat_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Bat Spawn Egg',
    },
    ['minecraft:bee_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Bee Spawn Egg',
    },
    ['minecraft:blaze_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Blaze Spawn Egg',
    },
    ['minecraft:cat_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Cat Spawn Egg',
    },
    ['minecraft:cave_spider_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Cave Spider Spawn Egg',
    },
    ['minecraft:chicken_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Chicken Spawn Egg',
    },
    ['minecraft:cod_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Cod Spawn Egg',
    },
    ['minecraft:cow_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Cow Spawn Egg',
    },
    ['minecraft:creeper_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Creeper Spawn Egg',
    },
    ['minecraft:dolphin_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Dolphin Spawn Egg',
    },
    ['minecraft:donkey_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Donkey Spawn Egg',
    },
    ['minecraft:drowned_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Drowned Spawn Egg',
    },
    ['minecraft:elder_guardian_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Elder Guardian Spawn Egg',
    },
    ['minecraft:enderman_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Enderman Spawn Egg',
    },
    ['minecraft:endermite_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Endermite Spawn Egg',
    },
    ['minecraft:evoker_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Evoker Spawn Egg',
    },
    ['minecraft:fox_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Fox Spawn Egg',
    },
    ['minecraft:ghast_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Ghast Spawn Egg',
    },
    ['minecraft:glow_squid_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Glow Squid Spawn Egg',
    },
    ['minecraft:goat_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Goat Spawn Egg',
    },
    ['minecraft:guardian_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Guardian Spawn Egg',
    },
    ['minecraft:hoglin_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Hoglin Spawn Egg',
    },
    ['minecraft:horse_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Horse Spawn Egg',
    },
    ['minecraft:husk_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Husk Spawn Egg',
    },
    ['minecraft:llama_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Llama Spawn Egg',
    },
    ['minecraft:magma_cube_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Magma Cube Spawn Egg',
    },
    ['minecraft:mooshroom_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Mooshroom Spawn Egg',
    },
    ['minecraft:mule_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Mule Spawn Egg',
    },
    ['minecraft:ocelot_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Ocelot Spawn Egg',
    },
    ['minecraft:panda_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Panda Spawn Egg',
    },
    ['minecraft:parrot_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Parrot Spawn Egg',
    },
    ['minecraft:phantom_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Phantom Spawn Egg',
    },
    ['minecraft:pig_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Pig Spawn Egg',
    },
    ['minecraft:piglin_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Piglin Spawn Egg',
    },
    ['minecraft:piglin_brute_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Piglin Brute Spawn Egg',
    },
    ['minecraft:pillager_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Pillager Spawn Egg',
    },
    ['minecraft:polar_bear_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Polar Bear Spawn Egg',
    },
    ['minecraft:pufferfish_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Pufferfish Spawn Egg',
    },
    ['minecraft:rabbit_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Rabbit Spawn Egg',
    },
    ['minecraft:ravager_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Ravager Spawn Egg',
    },
    ['minecraft:salmon_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Salmon Spawn Egg',
    },
    ['minecraft:sheep_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Sheep Spawn Egg',
    },
    ['minecraft:shulker_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Shulker Spawn Egg',
    },
    ['minecraft:silverfish_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Silverfish Spawn Egg',
    },
    ['minecraft:skeleton_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Skeleton Spawn Egg',
    },
    ['minecraft:skeleton_horse_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Skeleton Horse Spawn Egg',
    },
    ['minecraft:slime_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Slime Spawn Egg',
    },
    ['minecraft:spider_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Spider Spawn Egg',
    },
    ['minecraft:squid_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Squid Spawn Egg',
    },
    ['minecraft:stray_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Stray Spawn Egg',
    },
    ['minecraft:strider_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Strider Spawn Egg',
    },
    ['minecraft:trader_llama_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Trader Llama Spawn Egg',
    },
    ['minecraft:tropical_fish_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Tropical Fish Spawn Egg',
    },
    ['minecraft:turtle_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Turtle Spawn Egg',
    },
    ['minecraft:vex_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Vex Spawn Egg',
    },
    ['minecraft:villager_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Villager Spawn Egg',
    },
    ['minecraft:vindicator_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Vindicator Spawn Egg',
    },
    ['minecraft:wandering_trader_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Wandering Trader Spawn Egg',
    },
    ['minecraft:witch_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Witch Spawn Egg',
    },
    ['minecraft:wither_skeleton_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Wither Skeleton Spawn Egg',
    },
    ['minecraft:wolf_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Wolf Spawn Egg',
    },
    ['minecraft:zoglin_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Zoglin Spawn Egg',
    },
    ['minecraft:zombie_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Zombie Spawn Egg',
    },
    ['minecraft:zombie_horse_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Zombie Horse Spawn Egg',
    },
    ['minecraft:zombie_villager_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Zombie Villager Spawn Egg',
    },
    ['minecraft:zombified_piglin_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Zombified Piglin Spawn Egg',
    },
    ['minecraft:experience_bottle'] = {
        mod = 'Minecraft',
        name = 'Bottle o\' Enchanting',
    },
    ['minecraft:fire_charge'] = {
        mod = 'Minecraft',
        name = 'Fire Charge',
    },
    ['minecraft:writable_book'] = {
        mod = 'Minecraft',
        name = 'Book and Quill',
    },
    ['minecraft:written_book'] = {
        mod = 'Minecraft',
        name = 'Written Book',
    },
    ['minecraft:item_frame'] = {
        mod = 'Minecraft',
        name = 'Item Frame',
    },
    ['minecraft:glow_item_frame'] = {
        mod = 'Minecraft',
        name = 'Glow Item Frame',
    },
    ['minecraft:flower_pot'] = {
        mod = 'Minecraft',
        name = 'Flower Pot',
    },
    ['minecraft:carrot'] = {
        mod = 'Minecraft',
        name = 'Carrot',
    },
    ['minecraft:potato'] = {
        mod = 'Minecraft',
        name = 'Potato',
    },
    ['minecraft:baked_potato'] = {
        mod = 'Minecraft',
        name = 'Baked Potato',
    },
    ['minecraft:poisonous_potato'] = {
        mod = 'Minecraft',
        name = 'Poisonous Potato',
    },
    ['minecraft:map'] = {
        mod = 'Minecraft',
        name = 'Empty Map',
    },
    ['minecraft:golden_carrot'] = {
        mod = 'Minecraft',
        name = 'Golden Carrot',
    },
    ['minecraft:skeleton_skull'] = {
        mod = 'Minecraft',
        name = 'Skeleton Skull',
    },
    ['minecraft:wither_skeleton_skull'] = {
        mod = 'Minecraft',
        name = 'Wither Skeleton Skull',
    },
    ['minecraft:player_head'] = {
        mod = 'Minecraft',
        name = 'Player Head',
    },
    ['minecraft:zombie_head'] = {
        mod = 'Minecraft',
        name = 'Zombie Head',
    },
    ['minecraft:creeper_head'] = {
        mod = 'Minecraft',
        name = 'Creeper Head',
    },
    ['minecraft:dragon_head'] = {
        mod = 'Minecraft',
        name = 'Dragon Head',
    },
    ['minecraft:nether_star'] = {
        mod = 'Minecraft',
        name = 'Nether Star',
    },
    ['minecraft:pumpkin_pie'] = {
        mod = 'Minecraft',
        name = 'Pumpkin Pie',
    },
    ['minecraft:firework_rocket'] = {
        mod = 'Minecraft',
        name = 'Firework Rocket',
    },
    ['minecraft:firework_star'] = {
        mod = 'Minecraft',
        name = 'Firework Star',
    },
    ['minecraft:enchanted_book'] = {
        mod = 'Minecraft',
        name = 'Enchanted Book',
    },
    ['minecraft:nether_brick'] = {
        mod = 'Minecraft',
        name = 'Nether Brick',
    },
    ['minecraft:prismarine_shard'] = {
        mod = 'Minecraft',
        name = 'Prismarine Shard',
    },
    ['minecraft:prismarine_crystals'] = {
        mod = 'Minecraft',
        name = 'Prismarine Crystals',
    },
    ['minecraft:rabbit'] = {
        mod = 'Minecraft',
        name = 'Raw Rabbit',
    },
    ['minecraft:cooked_rabbit'] = {
        mod = 'Minecraft',
        name = 'Cooked Rabbit',
    },
    ['minecraft:rabbit_stew'] = {
        mod = 'Minecraft',
        name = 'Rabbit Stew',
    },
    ['minecraft:rabbit_foot'] = {
        mod = 'Minecraft',
        name = 'Rabbit\'s Foot',
    },
    ['minecraft:rabbit_hide'] = {
        mod = 'Minecraft',
        name = 'Rabbit Hide',
    },
    ['minecraft:armor_stand'] = {
        mod = 'Minecraft',
        name = 'Armor Stand',
    },
    ['minecraft:iron_horse_armor'] = {
        mod = 'Minecraft',
        name = 'Iron Horse Armor',
    },
    ['minecraft:golden_horse_armor'] = {
        mod = 'Minecraft',
        name = 'Golden Horse Armor',
    },
    ['minecraft:diamond_horse_armor'] = {
        mod = 'Minecraft',
        name = 'Diamond Horse Armor',
    },
    ['minecraft:leather_horse_armor'] = {
        mod = 'Minecraft',
        name = 'Leather Horse Armor',
    },
    ['minecraft:lead'] = {
        mod = 'Minecraft',
        name = 'Lead',
    },
    ['minecraft:name_tag'] = {
        mod = 'Minecraft',
        name = 'Name Tag',
    },
    ['minecraft:command_block_minecart'] = {
        mod = 'Minecraft',
        name = 'Minecart with Command Block',
    },
    ['minecraft:mutton'] = {
        mod = 'Minecraft',
        name = 'Raw Mutton',
    },
    ['minecraft:cooked_mutton'] = {
        mod = 'Minecraft',
        name = 'Cooked Mutton',
    },
    ['minecraft:white_banner'] = {
        mod = 'Minecraft',
        name = 'White Banner',
    },
    ['minecraft:orange_banner'] = {
        mod = 'Minecraft',
        name = 'Orange Banner',
    },
    ['minecraft:magenta_banner'] = {
        mod = 'Minecraft',
        name = 'Magenta Banner',
    },
    ['minecraft:light_blue_banner'] = {
        mod = 'Minecraft',
        name = 'Light Blue Banner',
    },
    ['minecraft:yellow_banner'] = {
        mod = 'Minecraft',
        name = 'Yellow Banner',
    },
    ['minecraft:lime_banner'] = {
        mod = 'Minecraft',
        name = 'Lime Banner',
    },
    ['minecraft:pink_banner'] = {
        mod = 'Minecraft',
        name = 'Pink Banner',
    },
    ['minecraft:gray_banner'] = {
        mod = 'Minecraft',
        name = 'Gray Banner',
    },
    ['minecraft:light_gray_banner'] = {
        mod = 'Minecraft',
        name = 'Light Gray Banner',
    },
    ['minecraft:cyan_banner'] = {
        mod = 'Minecraft',
        name = 'Cyan Banner',
    },
    ['minecraft:purple_banner'] = {
        mod = 'Minecraft',
        name = 'Purple Banner',
    },
    ['minecraft:blue_banner'] = {
        mod = 'Minecraft',
        name = 'Blue Banner',
    },
    ['minecraft:brown_banner'] = {
        mod = 'Minecraft',
        name = 'Brown Banner',
    },
    ['minecraft:green_banner'] = {
        mod = 'Minecraft',
        name = 'Green Banner',
    },
    ['minecraft:red_banner'] = {
        mod = 'Minecraft',
        name = 'Red Banner',
    },
    ['minecraft:black_banner'] = {
        mod = 'Minecraft',
        name = 'Black Banner',
    },
    ['minecraft:end_crystal'] = {
        mod = 'Minecraft',
        name = 'End Crystal',
    },
    ['minecraft:chorus_fruit'] = {
        mod = 'Minecraft',
        name = 'Chorus Fruit',
    },
    ['minecraft:popped_chorus_fruit'] = {
        mod = 'Minecraft',
        name = 'Popped Chorus Fruit',
    },
    ['minecraft:beetroot'] = {
        mod = 'Minecraft',
        name = 'Beetroot',
    },
    ['minecraft:beetroot_seeds'] = {
        mod = 'Minecraft',
        name = 'Beetroot Seeds',
    },
    ['minecraft:beetroot_soup'] = {
        mod = 'Minecraft',
        name = 'Beetroot Soup',
    },
    ['minecraft:dragon_breath'] = {
        mod = 'Minecraft',
        name = 'Dragon\'s Breath',
    },
    ['minecraft:splash_potion'] = {
        mod = 'Minecraft',
        name = 'Splash Potion',
    },
    ['minecraft:spectral_arrow'] = {
        mod = 'Minecraft',
        name = 'Spectral Arrow',
    },
    ['minecraft:tipped_arrow'] = {
        mod = 'Minecraft',
        name = 'Tipped Arrow',
    },
    ['minecraft:lingering_potion'] = {
        mod = 'Minecraft',
        name = 'Lingering Potion',
    },
    ['minecraft:shield'] = {
        mod = 'Minecraft',
        name = 'Shield',
    },
    ['minecraft:totem_of_undying'] = {
        mod = 'Minecraft',
        name = 'Totem of Undying',
    },
    ['minecraft:shulker_shell'] = {
        mod = 'Minecraft',
        name = 'Shulker Shell',
    },
    ['minecraft:iron_nugget'] = {
        mod = 'Minecraft',
        name = 'Iron Nugget',
    },
    ['minecraft:knowledge_book'] = {
        mod = 'Minecraft',
        name = 'Knowledge Book',
    },
    ['minecraft:debug_stick'] = {
        mod = 'Minecraft',
        name = 'Debug Stick',
    },
    ['minecraft:music_disc_13'] = {
        mod = 'Minecraft',
        name = 'Music Disc 13',
    },
    ['minecraft:music_disc_cat'] = {
        mod = 'Minecraft',
        name = 'Music Disc Cat',
    },
    ['minecraft:music_disc_blocks'] = {
        mod = 'Minecraft',
        name = 'Music Disc Blocks',
    },
    ['minecraft:music_disc_chirp'] = {
        mod = 'Minecraft',
        name = 'Music Disc Chirp',
    },
    ['minecraft:music_disc_far'] = {
        mod = 'Minecraft',
        name = 'Music Disc Far',
    },
    ['minecraft:music_disc_mall'] = {
        mod = 'Minecraft',
        name = 'Music Disc Mall',
    },
    ['minecraft:music_disc_mellohi'] = {
        mod = 'Minecraft',
        name = 'Music Disc Mellohi',
    },
    ['minecraft:music_disc_stal'] = {
        mod = 'Minecraft',
        name = 'Music Disc Stal',
    },
    ['minecraft:music_disc_strad'] = {
        mod = 'Minecraft',
        name = 'Music Disc Strad',
    },
    ['minecraft:music_disc_ward'] = {
        mod = 'Minecraft',
        name = 'Music Disc Ward',
    },
    ['minecraft:music_disc_11'] = {
        mod = 'Minecraft',
        name = 'Music Disc 11',
    },
    ['minecraft:music_disc_wait'] = {
        mod = 'Minecraft',
        name = 'Music Disc Wait',
    },
    ['minecraft:music_disc_otherside'] = {
        mod = 'Minecraft',
        name = 'Music Disc Otherside',
    },
    ['minecraft:music_disc_pigstep'] = {
        mod = 'Minecraft',
        name = 'Music Disc Pigstep',
    },
    ['minecraft:trident'] = {
        mod = 'Minecraft',
        name = 'Trident',
    },
    ['minecraft:phantom_membrane'] = {
        mod = 'Minecraft',
        name = 'Phantom Membrane',
    },
    ['minecraft:nautilus_shell'] = {
        mod = 'Minecraft',
        name = 'Nautilus Shell',
    },
    ['minecraft:heart_of_the_sea'] = {
        mod = 'Minecraft',
        name = 'Heart of the Sea',
    },
    ['minecraft:crossbow'] = {
        mod = 'Minecraft',
        name = 'Crossbow',
    },
    ['minecraft:suspicious_stew'] = {
        mod = 'Minecraft',
        name = 'Suspicious Stew',
    },
    ['minecraft:loom'] = {
        mod = 'Minecraft',
        name = 'Loom',
    },
    ['minecraft:flower_banner_pattern'] = {
        mod = 'Minecraft',
        name = 'Flower Charge Banner Pattern',
    },
    ['minecraft:creeper_banner_pattern'] = {
        mod = 'Minecraft',
        name = 'Creeper Charge Banner Pattern',
    },
    ['minecraft:skull_banner_pattern'] = {
        mod = 'Minecraft',
        name = 'Skull Charge Banner Pattern',
    },
    ['minecraft:mojang_banner_pattern'] = {
        mod = 'Minecraft',
        name = 'Thing Banner Pattern',
    },
    ['minecraft:globe_banner_pattern'] = {
        mod = 'Minecraft',
        name = 'Globe Banner Pattern',
    },
    ['minecraft:piglin_banner_pattern'] = {
        mod = 'Minecraft',
        name = 'Snout Banner Pattern',
    },
    ['minecraft:composter'] = {
        mod = 'Minecraft',
        name = 'Composter',
    },
    ['minecraft:barrel'] = {
        mod = 'Minecraft',
        name = 'Barrel',
    },
    ['minecraft:smoker'] = {
        mod = 'Minecraft',
        name = 'Smoker',
    },
    ['minecraft:blast_furnace'] = {
        mod = 'Minecraft',
        name = 'Blast Furnace',
    },
    ['minecraft:cartography_table'] = {
        mod = 'Minecraft',
        name = 'Cartography Table',
    },
    ['minecraft:fletching_table'] = {
        mod = 'Minecraft',
        name = 'Fletching Table',
    },
    ['minecraft:grindstone'] = {
        mod = 'Minecraft',
        name = 'Grindstone',
    },
    ['minecraft:smithing_table'] = {
        mod = 'Minecraft',
        name = 'Smithing Table',
    },
    ['minecraft:stonecutter'] = {
        mod = 'Minecraft',
        name = 'Stonecutter',
    },
    ['minecraft:bell'] = {
        mod = 'Minecraft',
        name = 'Bell',
    },
    ['minecraft:lantern'] = {
        mod = 'Minecraft',
        name = 'Lantern',
    },
    ['minecraft:soul_lantern'] = {
        mod = 'Minecraft',
        name = 'Soul Lantern',
    },
    ['minecraft:sweet_berries'] = {
        mod = 'Minecraft',
        name = 'Sweet Berries',
    },
    ['minecraft:glow_berries'] = {
        mod = 'Minecraft',
        name = 'Glow Berries',
    },
    ['minecraft:campfire'] = {
        mod = 'Minecraft',
        name = 'Campfire',
    },
    ['minecraft:soul_campfire'] = {
        mod = 'Minecraft',
        name = 'Soul Campfire',
    },
    ['minecraft:shroomlight'] = {
        mod = 'Minecraft',
        name = 'Shroomlight',
    },
    ['minecraft:honeycomb'] = {
        mod = 'Minecraft',
        name = 'Honeycomb',
    },
    ['minecraft:bee_nest'] = {
        mod = 'Minecraft',
        name = 'Bee Nest',
    },
    ['minecraft:beehive'] = {
        mod = 'Minecraft',
        name = 'Beehive',
    },
    ['minecraft:honey_bottle'] = {
        mod = 'Minecraft',
        name = 'Honey Bottle',
    },
    ['minecraft:honeycomb_block'] = {
        mod = 'Minecraft',
        name = 'Honeycomb Block',
    },
    ['minecraft:lodestone'] = {
        mod = 'Minecraft',
        name = 'Lodestone',
    },
    ['minecraft:crying_obsidian'] = {
        mod = 'Minecraft',
        name = 'Crying Obsidian',
    },
    ['minecraft:blackstone'] = {
        mod = 'Minecraft',
        name = 'Blackstone',
    },
    ['minecraft:blackstone_slab'] = {
        mod = 'Minecraft',
        name = 'Blackstone Slab',
    },
    ['minecraft:blackstone_stairs'] = {
        mod = 'Minecraft',
        name = 'Blackstone Stairs',
    },
    ['minecraft:gilded_blackstone'] = {
        mod = 'Minecraft',
        name = 'Gilded Blackstone',
    },
    ['minecraft:polished_blackstone'] = {
        mod = 'Minecraft',
        name = 'Polished Blackstone',
    },
    ['minecraft:polished_blackstone_slab'] = {
        mod = 'Minecraft',
        name = 'Polished Blackstone Slab',
    },
    ['minecraft:polished_blackstone_stairs'] = {
        mod = 'Minecraft',
        name = 'Polished Blackstone Stairs',
    },
    ['minecraft:chiseled_polished_blackstone'] = {
        mod = 'Minecraft',
        name = 'Chiseled Polished Blackstone',
    },
    ['minecraft:polished_blackstone_bricks'] = {
        mod = 'Minecraft',
        name = 'Polished Blackstone Bricks',
    },
    ['minecraft:polished_blackstone_brick_slab'] = {
        mod = 'Minecraft',
        name = 'Polished Blackstone Brick Slab',
    },
    ['minecraft:polished_blackstone_brick_stairs'] = {
        mod = 'Minecraft',
        name = 'Polished Blackstone Brick Stairs',
    },
    ['minecraft:cracked_polished_blackstone_bricks'] = {
        mod = 'Minecraft',
        name = 'Cracked Polished Blackstone Bricks',
    },
    ['minecraft:respawn_anchor'] = {
        mod = 'Minecraft',
        name = 'Respawn Anchor',
    },
    ['minecraft:candle'] = {
        mod = 'Minecraft',
        name = 'Candle',
    },
    ['minecraft:white_candle'] = {
        mod = 'Minecraft',
        name = 'White Candle',
    },
    ['minecraft:orange_candle'] = {
        mod = 'Minecraft',
        name = 'Orange Candle',
    },
    ['minecraft:magenta_candle'] = {
        mod = 'Minecraft',
        name = 'Magenta Candle',
    },
    ['minecraft:light_blue_candle'] = {
        mod = 'Minecraft',
        name = 'Light Blue Candle',
    },
    ['minecraft:yellow_candle'] = {
        mod = 'Minecraft',
        name = 'Yellow Candle',
    },
    ['minecraft:lime_candle'] = {
        mod = 'Minecraft',
        name = 'Lime Candle',
    },
    ['minecraft:pink_candle'] = {
        mod = 'Minecraft',
        name = 'Pink Candle',
    },
    ['minecraft:gray_candle'] = {
        mod = 'Minecraft',
        name = 'Gray Candle',
    },
    ['minecraft:light_gray_candle'] = {
        mod = 'Minecraft',
        name = 'Light Gray Candle',
    },
    ['minecraft:cyan_candle'] = {
        mod = 'Minecraft',
        name = 'Cyan Candle',
    },
    ['minecraft:purple_candle'] = {
        mod = 'Minecraft',
        name = 'Purple Candle',
    },
    ['minecraft:blue_candle'] = {
        mod = 'Minecraft',
        name = 'Blue Candle',
    },
    ['minecraft:brown_candle'] = {
        mod = 'Minecraft',
        name = 'Brown Candle',
    },
    ['minecraft:green_candle'] = {
        mod = 'Minecraft',
        name = 'Green Candle',
    },
    ['minecraft:red_candle'] = {
        mod = 'Minecraft',
        name = 'Red Candle',
    },
    ['minecraft:black_candle'] = {
        mod = 'Minecraft',
        name = 'Black Candle',
    },
    ['minecraft:small_amethyst_bud'] = {
        mod = 'Minecraft',
        name = 'Small Amethyst Bud',
    },
    ['minecraft:medium_amethyst_bud'] = {
        mod = 'Minecraft',
        name = 'Medium Amethyst Bud',
    },
    ['minecraft:large_amethyst_bud'] = {
        mod = 'Minecraft',
        name = 'Large Amethyst Bud',
    },
    ['minecraft:amethyst_cluster'] = {
        mod = 'Minecraft',
        name = 'Amethyst Cluster',
    },
    ['minecraft:pointed_dripstone'] = {
        mod = 'Minecraft',
        name = 'Pointed Dripstone',
    },
    ['createastral:cogwheel_skull'] = {
        mod = 'Create Astral',
        kubeTooltip = { '&7Timestop I' },
    },
    ['createastral:t1_upgrade'] = {
        mod = 'Create Astral',
        kubeTooltip = { '&7Drawer Slot capacity: &a2x' },
    },
    ['createastral:t2_upgrade'] = {
        mod = 'Create Astral',
        kubeTooltip = { '&7Drawer Slot capacity: &a4x' },
    },
    ['createastral:t3_upgrade'] = {
        mod = 'Create Astral',
        kubeTooltip = { '&7Drawer Slot capacity: &a16x' },
    },
    ['createastral:t4_upgrade'] = {
        mod = 'Create Astral',
        kubeTooltip = { '&7Drawer Slot capacity: &a64x' },
    },
    ['createastral:t5_upgrade'] = {
        mod = 'Create Astral',
        kubeTooltip = { '&7Drawer Slot capacity: &a256x' },
    },
    ['createastral:t6_upgrade'] = {
        mod = 'Create Astral',
        kubeTooltip = { '&7Drawer Slot capacity: &a1048576x' },
    },
    ['extended_drawers:downgrade'] = {
        mod = 'Extended Drawers',
        kubeTooltip = { '&7Reduces the Drawer Slot capacity to &c64&7.' },
    },
    ['extended_drawers:lock'] = {
        mod = 'Extended Drawers',
        kubeTooltip = { '&7Shift-Right-click the Drawer Slot to &elock it&7 to the item inside.' },
    },
}
