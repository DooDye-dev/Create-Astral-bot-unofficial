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
--	 shiftt : Affiche le shifttooltip en vert
--	 info : Affiche une info KubeJS
--	 advancedt : Affiche une info longue et avancée
--
-- Le nom affiché utilise name, puis est déduit de l'ID si ce champ est absent.
-- ============================================================================

return {
    ['minecraft:acacia_boat'] = {
        mod = 'Minecraft',
        name = 'Acacia Boat',
        url = 'https://mine' .. 'craft.wiki/w/Acacia_Boat',
        image = 'Acacia Boat.png'
    },
    ['minecraft:acacia_button'] = {
        mod = 'Minecraft',
        name = 'Acacia Button',
        url = 'https://mine' .. 'craft.wiki/w/Acacia_Button',
        image = 'Acacia Button.png'
    },
    ['minecraft:acacia_door'] = {
        mod = 'Minecraft',
        name = 'Acacia Door',
        url = 'https://mine' .. 'craft.wiki/w/Acacia_Door',
        image = 'Acacia Door.png'
    },
    ['minecraft:acacia_fence'] = {
        mod = 'Minecraft',
        name = 'Acacia Fence',
        url = 'https://mine' .. 'craft.wiki/w/Acacia_Fence',
        image = 'Acacia Fence.png'
    },
    ['minecraft:acacia_fence_gate'] = {
        mod = 'Minecraft',
        name = 'Acacia Fence Gate',
        url = 'https://mine' .. 'craft.wiki/w/Acacia_Fence_Gate',
        image = 'Acacia Fence Gate.png'
    },
    ['minecraft:acacia_leaves'] = {
        mod = 'Minecraft',
        name = 'Acacia Leaves',
        url = 'https://mine' .. 'craft.wiki/w/Acacia_Leaves',
        image = 'Acacia Leaves.png'
    },
    ['minecraft:acacia_log'] = {
        mod = 'Minecraft',
        name = 'Acacia Log',
        url = 'https://mine' .. 'craft.wiki/w/Acacia_Log',
        image = 'Acacia Log.png'
    },
    ['minecraft:acacia_planks'] = {
        mod = 'Minecraft',
        name = 'Acacia Planks',
        url = 'https://mine' .. 'craft.wiki/w/Acacia_Planks',
        image = 'Acacia Planks.png'
    },
    ['minecraft:acacia_pressure_plate'] = {
        mod = 'Minecraft',
        name = 'Acacia Pressure Plate',
        url = 'https://mine' .. 'craft.wiki/w/Acacia_Pressure_Plate',
        image = 'Acacia Pressure Plate.png'
    },
    ['minecraft:acacia_sapling'] = {
        mod = 'Minecraft',
        name = 'Acacia Sapling',
        url = 'https://mine' .. 'craft.wiki/w/Acacia_Sapling',
        image = 'Acacia Sapling.png'
    },
    ['minecraft:acacia_sign'] = {
        mod = 'Minecraft',
        name = 'Acacia Sign',
        url = 'https://mine' .. 'craft.wiki/w/Acacia_Sign',
        image = 'Acacia Sign.png'
    },
    ['minecraft:acacia_slab'] = {
        mod = 'Minecraft',
        name = 'Acacia Slab',
        url = 'https://mine' .. 'craft.wiki/w/Acacia_Slab',
        image = 'Acacia Slab.png'
    },
    ['minecraft:acacia_stairs'] = {
        mod = 'Minecraft',
        name = 'Acacia Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Acacia_Stairs',
        image = 'Acacia Stairs.png'
    },
    ['minecraft:acacia_trapdoor'] = {
        mod = 'Minecraft',
        name = 'Acacia Trapdoor',
        url = 'https://mine' .. 'craft.wiki/w/Acacia_Trapdoor',
        image = 'Acacia Trapdoor.png'
    },
    ['minecraft:acacia_wood'] = {
        mod = 'Minecraft',
        name = 'Acacia Wood',
        url = 'https://mine' .. 'craft.wiki/w/Acacia_Wood',
        image = 'Acacia Wood.png'
    },
    ['minecraft:activator_rail'] = {
        mod = 'Minecraft',
        name = 'Activator Rail',
        url = 'https://mine' .. 'craft.wiki/w/Activator_Rail',
        image = 'Activator Rail.png'
    },
    ['minecraft:air'] = {
        mod = 'Minecraft',
        name = 'Air',
        url = 'https://mine' .. 'craft.wiki/w/Air',
        image = 'Air.png'
    },
    ['minecraft:allium'] = {
        mod = 'Minecraft',
        name = 'Allium',
        url = 'https://mine' .. 'craft.wiki/w/Allium',
        image = 'Allium.png'
    },
    ['minecraft:amethyst_block'] = {
        mod = 'Minecraft',
        name = 'Block of Amethyst',
        url = 'https://mine' .. 'craft.wiki/w/Block_of_Amethyst',
        image = 'Block of Amethyst.png'
    },
    ['minecraft:amethyst_cluster'] = {
        mod = 'Minecraft',
        name = 'Amethyst Cluster',
        url = 'https://mine' .. 'craft.wiki/w/Amethyst_Cluster',
        image = 'Amethyst Cluster.png'
    },
    ['minecraft:amethyst_shard'] = {
        mod = 'Minecraft',
        name = 'Amethyst Shard',
        url = 'https://mine' .. 'craft.wiki/w/Amethyst_Shard',
        image = 'Amethyst Shard.png'
    },
    ['minecraft:ancient_debris'] = {
        mod = 'Minecraft',
        name = 'Ancient Debris',
        url = 'https://mine' .. 'craft.wiki/w/Ancient_Debris',
        image = 'Ancient Debris.png',
        shiftt = 'Found underground on The Moon and Mars. Can be obtained from Bastions and infernal spires on Mars.'
    },
    ['minecraft:andesite'] = {
        mod = 'Minecraft',
        name = 'Andesite',
        url = 'https://mine' .. 'craft.wiki/w/Andesite',
        image = 'Andesite.png'
    },
    ['minecraft:andesite_slab'] = {
        mod = 'Minecraft',
        name = 'Andesite Slab',
        url = 'https://mine' .. 'craft.wiki/w/Andesite_Slab',
        image = 'Andesite Slab.png'
    },
    ['minecraft:andesite_stairs'] = {
        mod = 'Minecraft',
        name = 'Andesite Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Andesite_Stairs',
        image = 'Andesite Stairs.png'
    },
    ['minecraft:andesite_wall'] = {
        mod = 'Minecraft',
        name = 'Andesite Wall',
        url = 'https://mine' .. 'craft.wiki/w/Andesite_Wall',
        image = 'Andesite Wall.png'
    },
    ['minecraft:anvil'] = {
        mod = 'Minecraft',
        name = 'Anvil',
        url = 'https://mine' .. 'craft.wiki/w/Anvil',
        image = 'Anvil.png'
    },
    ['minecraft:apple'] = {
        mod = 'Minecraft',
        name = 'Apple',
        food = {
            hunger = 4,
            saturation = 2.4
        },
        url = 'https://mine' .. 'craft.wiki/w/Apple',
        image = 'Apple.png'
    },
    ['minecraft:armor_stand'] = {
        mod = 'Minecraft',
        name = 'Armor Stand',
        url = 'https://mine' .. 'craft.wiki/w/Armor_Stand',
        image = 'Armor Stand.png'
    },
    ['minecraft:arrow'] = {
        mod = 'Minecraft',
        name = 'Arrow',
        url = 'https://mine' .. 'craft.wiki/w/Arrow',
        image = 'Arrow.png'
    },
    ['minecraft:axolotl_bucket'] = {
        mod = 'Minecraft',
        name = 'Bucket of Axolotl',
        url = 'https://mine' .. 'craft.wiki/w/Bucket_of_Axolotl',
        image = 'Bucket of Axolotl.png'
    },
    ['minecraft:axolotl_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Axolotl Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Axolotl_Spawn_Egg',
        image = 'Axolotl Spawn Egg.png'
    },
    ['minecraft:azalea'] = {
        mod = 'Minecraft',
        name = 'Azalea',
        url = 'https://mine' .. 'craft.wiki/w/Azalea',
        image = 'Azalea.png'
    },
    ['minecraft:azalea_leaves'] = {
        mod = 'Minecraft',
        name = 'Azalea Leaves',
        url = 'https://mine' .. 'craft.wiki/w/Azalea_Leaves',
        image = 'Azalea Leaves.png'
    },
    ['minecraft:azure_bluet'] = {
        mod = 'Minecraft',
        name = 'Azure Bluet',
        url = 'https://mine' .. 'craft.wiki/w/Azure_Bluet',
        image = 'Azure Bluet.png'
    },
    ['minecraft:baked_potato'] = {
        mod = 'Minecraft',
        name = 'Baked Potato',
        food = {
            hunger = 5,
            saturation = 6
        },
        url = 'https://mine' .. 'craft.wiki/w/Baked_Potato',
        image = 'Baked Potato.png'
    },
    ['minecraft:bamboo'] = {
        mod = 'Minecraft',
        name = 'Bamboo',
        url = 'https://mine' .. 'craft.wiki/w/Bamboo',
        image = 'Bamboo.png'
    },
    ['minecraft:barrel'] = {
        mod = 'Minecraft',
        name = 'Barrel',
        url = 'https://mine' .. 'craft.wiki/w/Barrel',
        image = 'Barrel.png'
    },
    ['minecraft:barrier'] = {
        mod = 'Minecraft',
        name = 'Barrier',
        url = 'https://mine' .. 'craft.wiki/w/Barrier',
        image = 'Barrier.png'
    },
    ['minecraft:basalt'] = {
        mod = 'Minecraft',
        name = 'Basalt',
        url = 'https://mine' .. 'craft.wiki/w/Basalt',
        image = 'Basalt.png'
    },
    ['minecraft:bat_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Bat Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Bat_Spawn_Egg',
        image = 'Bat Spawn Egg.png'
    },
    ['minecraft:beacon'] = {
        mod = 'Minecraft',
        name = 'Beacon',
        url = 'https://mine' .. 'craft.wiki/w/Beacon',
        image = 'Beacon.png'
    },
    ['minecraft:bedrock'] = {
        mod = 'Minecraft',
        name = 'Bedrock',
        url = 'https://mine' .. 'craft.wiki/w/Bedrock',
        image = 'Bedrock.png'
    },
    ['minecraft:bee_nest'] = {
        mod = 'Minecraft',
        name = 'Bee Nest',
        url = 'https://mine' .. 'craft.wiki/w/Bee_Nest',
        image = 'Bee Nest.png'
    },
    ['minecraft:bee_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Bee Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Bee_Spawn_Egg',
        image = 'Bee Spawn Egg.png'
    },
    ['minecraft:beef'] = {
        mod = 'Minecraft',
        name = 'Raw Beef',
        food = {
            hunger = 3,
            saturation = 1.8
        },
        url = 'https://mine' .. 'craft.wiki/w/Raw_Beef',
        image = 'Raw Beef.png'
    },
    ['minecraft:beehive'] = {
        mod = 'Minecraft',
        name = 'Beehive',
        url = 'https://mine' .. 'craft.wiki/w/Beehive',
        image = 'Beehive.png'
    },
    ['minecraft:beetroot'] = {
        mod = 'Minecraft',
        name = 'Beetroot',
        food = {
            hunger = 1,
            saturation = 1.2
        },
        url = 'https://mine' .. 'craft.wiki/w/Beetroot',
        image = 'Beetroot.png'
    },
    ['minecraft:beetroot_seeds'] = {
        mod = 'Minecraft',
        name = 'Beetroot Seeds',
        url = 'https://mine' .. 'craft.wiki/w/Beetroot_Seeds',
        image = 'Beetroot Seeds.png'
    },
    ['minecraft:beetroot_soup'] = {
        mod = 'Minecraft',
        name = 'Beetroot Soup',
        food = {
            hunger = 6,
            saturation = 7.2
        },
        url = 'https://mine' .. 'craft.wiki/w/Beetroot_Soup',
        image = 'Beetroot Soup.png'
    },
    ['minecraft:bell'] = {
        mod = 'Minecraft',
        name = 'Bell',
        url = 'https://mine' .. 'craft.wiki/w/Bell',
        image = 'Bell.png'
    },
    ['minecraft:big_dripleaf'] = {
        mod = 'Minecraft',
        name = 'Big Dripleaf',
        url = 'https://mine' .. 'craft.wiki/w/Big_Dripleaf',
        image = 'Big Dripleaf.png'
    },
    ['minecraft:birch_boat'] = {
        mod = 'Minecraft',
        name = 'Birch Boat',
        url = 'https://mine' .. 'craft.wiki/w/Birch_Boat',
        image = 'Birch Boat.png'
    },
    ['minecraft:birch_button'] = {
        mod = 'Minecraft',
        name = 'Birch Button',
        url = 'https://mine' .. 'craft.wiki/w/Birch_Button',
        image = 'Birch Button.png'
    },
    ['minecraft:birch_door'] = {
        mod = 'Minecraft',
        name = 'Birch Door',
        url = 'https://mine' .. 'craft.wiki/w/Birch_Door',
        image = 'Birch Door.png'
    },
    ['minecraft:birch_fence'] = {
        mod = 'Minecraft',
        name = 'Birch Fence',
        url = 'https://mine' .. 'craft.wiki/w/Birch_Fence',
        image = 'Birch Fence.png'
    },
    ['minecraft:birch_fence_gate'] = {
        mod = 'Minecraft',
        name = 'Birch Fence Gate',
        url = 'https://mine' .. 'craft.wiki/w/Birch_Fence_Gate',
        image = 'Birch Fence Gate.png'
    },
    ['minecraft:birch_leaves'] = {
        mod = 'Minecraft',
        name = 'Birch Leaves',
        url = 'https://mine' .. 'craft.wiki/w/Birch_Leaves',
        image = 'Birch Leaves.png'
    },
    ['minecraft:birch_log'] = {
        mod = 'Minecraft',
        name = 'Birch Log',
        url = 'https://mine' .. 'craft.wiki/w/Birch_Log',
        image = 'Birch Log.png'
    },
    ['minecraft:birch_planks'] = {
        mod = 'Minecraft',
        name = 'Birch Planks',
        url = 'https://mine' .. 'craft.wiki/w/Birch_Planks',
        image = 'Birch Planks.png'
    },
    ['minecraft:birch_pressure_plate'] = {
        mod = 'Minecraft',
        name = 'Birch Pressure Plate',
        url = 'https://mine' .. 'craft.wiki/w/Birch_Pressure_Plate',
        image = 'Birch Pressure Plate.png'
    },
    ['minecraft:birch_sapling'] = {
        mod = 'Minecraft',
        name = 'Birch Sapling',
        url = 'https://mine' .. 'craft.wiki/w/Birch_Sapling',
        image = 'Birch Sapling.png'
    },
    ['minecraft:birch_sign'] = {
        mod = 'Minecraft',
        name = 'Birch Sign',
        url = 'https://mine' .. 'craft.wiki/w/Birch_Sign',
        image = 'Birch Sign.png'
    },
    ['minecraft:birch_slab'] = {
        mod = 'Minecraft',
        name = 'Birch Slab',
        url = 'https://mine' .. 'craft.wiki/w/Birch_Slab',
        image = 'Birch Slab.png'
    },
    ['minecraft:birch_stairs'] = {
        mod = 'Minecraft',
        name = 'Birch Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Birch_Stairs',
        image = 'Birch Stairs.png'
    },
    ['minecraft:birch_trapdoor'] = {
        mod = 'Minecraft',
        name = 'Birch Trapdoor',
        url = 'https://mine' .. 'craft.wiki/w/Birch_Trapdoor',
        image = 'Birch Trapdoor.png'
    },
    ['minecraft:birch_wood'] = {
        mod = 'Minecraft',
        name = 'Birch Wood',
        url = 'https://mine' .. 'craft.wiki/w/Birch_Wood',
        image = 'Birch Wood.png'
    },
    ['minecraft:black_banner'] = {
        mod = 'Minecraft',
        name = 'Black Banner',
        url = 'https://mine' .. 'craft.wiki/w/Black_Banner',
        image = 'Black Banner.png'
    },
    ['minecraft:black_bed'] = {
        mod = 'Minecraft',
        name = 'Black Bed',
        url = 'https://mine' .. 'craft.wiki/w/Black_Bed',
        image = 'Black Bed.png'
    },
    ['minecraft:black_candle'] = {
        mod = 'Minecraft',
        name = 'Black Candle',
        url = 'https://mine' .. 'craft.wiki/w/Black_Candle',
        image = 'Black Candle.png'
    },
    ['minecraft:black_carpet'] = {
        mod = 'Minecraft',
        name = 'Black Carpet',
        url = 'https://mine' .. 'craft.wiki/w/Black_Carpet',
        image = 'Black Carpet.png'
    },
    ['minecraft:black_concrete'] = {
        mod = 'Minecraft',
        name = 'Black Concrete',
        url = 'https://mine' .. 'craft.wiki/w/Black_Concrete',
        image = 'Black Concrete.png'
    },
    ['minecraft:black_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'Black Concrete Powder',
        url = 'https://mine' .. 'craft.wiki/w/Black_Concrete_Powder',
        image = 'Black Concrete Powder.png'
    },
    ['minecraft:black_dye'] = {
        mod = 'Minecraft',
        name = 'Black Dye',
        url = 'https://mine' .. 'craft.wiki/w/Black_Dye',
        image = 'Black Dye.png',
        info = 'Shift-Right-click the Drawer Slot to hide the label'
    },
    ['minecraft:black_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'Black Glazed Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Black_Glazed_Terracotta',
        image = 'Black Glazed Terracotta.png'
    },
    ['minecraft:black_shulker_box'] = {
        mod = 'Minecraft',
        name = 'Black Shulker Box',
        url = 'https://mine' .. 'craft.wiki/w/Black_Shulker_Box',
        image = 'Black Shulker Box.png'
    },
    ['minecraft:black_stained_glass'] = {
        mod = 'Minecraft',
        name = 'Black Stained Glass',
        url = 'https://mine' .. 'craft.wiki/w/Black_Stained_Glass',
        image = 'Black Stained Glass.png'
    },
    ['minecraft:black_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'Black Stained Glass Pane',
        url = 'https://mine' .. 'craft.wiki/w/Black_Stained_Glass_Pane',
        image = 'Black Stained Glass Pane.png'
    },
    ['minecraft:black_terracotta'] = {
        mod = 'Minecraft',
        name = 'Black Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Black_Terracotta',
        image = 'Black Terracotta.png'
    },
    ['minecraft:black_wool'] = {
        mod = 'Minecraft',
        name = 'Black Wool',
        url = 'https://mine' .. 'craft.wiki/w/Black_Wool',
        image = 'Black Wool.png'
    },
    ['minecraft:blackstone'] = {
        mod = 'Minecraft',
        name = 'Blackstone',
        url = 'https://mine' .. 'craft.wiki/w/Blackstone',
        image = 'Blackstone.png'
    },
    ['minecraft:blackstone_slab'] = {
        mod = 'Minecraft',
        name = 'Blackstone Slab',
        url = 'https://mine' .. 'craft.wiki/w/Blackstone_Slab',
        image = 'Blackstone Slab.png'
    },
    ['minecraft:blackstone_stairs'] = {
        mod = 'Minecraft',
        name = 'Blackstone Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Blackstone_Stairs',
        image = 'Blackstone Stairs.png'
    },
    ['minecraft:blackstone_wall'] = {
        mod = 'Minecraft',
        name = 'Blackstone Wall',
        url = 'https://mine' .. 'craft.wiki/w/Blackstone_Wall',
        image = 'Blackstone Wall.png'
    },
    ['minecraft:blast_furnace'] = {
        mod = 'Minecraft',
        name = 'Blast Furnace',
        url = 'https://mine' .. 'craft.wiki/w/Blast_Furnace',
        image = 'Blast Furnace.png'
    },
    ['minecraft:blaze_powder'] = {
        mod = 'Minecraft',
        name = 'Blaze Powder',
        url = 'https://mine' .. 'craft.wiki/w/Blaze_Powder',
        image = 'Blaze Powder.png'
    },
    ['minecraft:blaze_rod'] = {
        mod = 'Minecraft',
        name = 'Blaze Rod',
        url = 'https://mine' .. 'craft.wiki/w/Blaze_Rod',
        image = 'Blaze Rod.png',
        shiftt = 'Blazes are found on The Moon inside of the "Lunar Power Plant" structure.'
    },
    ['minecraft:blaze_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Blaze Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Blaze_Spawn_Egg',
        image = 'Blaze Spawn Egg.png'
    },
    ['minecraft:blue_banner'] = {
        mod = 'Minecraft',
        name = 'Blue Banner',
        url = 'https://mine' .. 'craft.wiki/w/Blue_Banner',
        image = 'Blue Banner.png'
    },
    ['minecraft:blue_bed'] = {
        mod = 'Minecraft',
        name = 'Blue Bed',
        url = 'https://mine' .. 'craft.wiki/w/Blue_Bed',
        image = 'Blue Bed.png'
    },
    ['minecraft:blue_candle'] = {
        mod = 'Minecraft',
        name = 'Blue Candle',
        url = 'https://mine' .. 'craft.wiki/w/Blue_Candle',
        image = 'Blue Candle.png'
    },
    ['minecraft:blue_carpet'] = {
        mod = 'Minecraft',
        name = 'Blue Carpet',
        url = 'https://mine' .. 'craft.wiki/w/Blue_Carpet',
        image = 'Blue Carpet.png'
    },
    ['minecraft:blue_concrete'] = {
        mod = 'Minecraft',
        name = 'Blue Concrete',
        url = 'https://mine' .. 'craft.wiki/w/Blue_Concrete',
        image = 'Blue Concrete.png'
    },
    ['minecraft:blue_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'Blue Concrete Powder',
        url = 'https://mine' .. 'craft.wiki/w/Blue_Concrete_Powder',
        image = 'Blue Concrete Powder.png'
    },
    ['minecraft:blue_dye'] = {
        mod = 'Minecraft',
        name = 'Blue Dye',
        url = 'https://mine' .. 'craft.wiki/w/Blue_Dye',
        image = 'Blue Dye.png'
    },
    ['minecraft:blue_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'Blue Glazed Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Blue_Glazed_Terracotta',
        image = 'Blue Glazed Terracotta.png'
    },
    ['minecraft:blue_ice'] = {
        mod = 'Minecraft',
        name = 'Blue Ice',
        url = 'https://mine' .. 'craft.wiki/w/Blue_Ice',
        image = 'Blue Ice.png'
    },
    ['minecraft:blue_orchid'] = {
        mod = 'Minecraft',
        name = 'Blue Orchid',
        url = 'https://mine' .. 'craft.wiki/w/Blue_Orchid',
        image = 'Blue Orchid.png'
    },
    ['minecraft:blue_shulker_box'] = {
        mod = 'Minecraft',
        name = 'Blue Shulker Box',
        url = 'https://mine' .. 'craft.wiki/w/Blue_Shulker_Box',
        image = 'Blue Shulker Box.png'
    },
    ['minecraft:blue_stained_glass'] = {
        mod = 'Minecraft',
        name = 'Blue Stained Glass',
        url = 'https://mine' .. 'craft.wiki/w/Blue_Stained_Glass',
        image = 'Blue Stained Glass.png'
    },
    ['minecraft:blue_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'Blue Stained Glass Pane',
        url = 'https://mine' .. 'craft.wiki/w/Blue_Stained_Glass_Pane',
        image = 'Blue Stained Glass Pane.png'
    },
    ['minecraft:blue_terracotta'] = {
        mod = 'Minecraft',
        name = 'Blue Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Blue_Terracotta',
        image = 'Blue Terracotta.png'
    },
    ['minecraft:blue_wool'] = {
        mod = 'Minecraft',
        name = 'Blue Wool',
        url = 'https://mine' .. 'craft.wiki/w/Blue_Wool',
        image = 'Blue Wool.png'
    },
    ['minecraft:bone'] = {
        mod = 'Minecraft',
        name = 'Bone',
        url = 'https://mine' .. 'craft.wiki/w/Bone',
        image = 'Bone.png'
    },
    ['minecraft:bone_block'] = {
        mod = 'Minecraft',
        name = 'Bone Block',
        url = 'https://mine' .. 'craft.wiki/w/Bone_Block',
        image = 'Bone Block.png'
    },
    ['minecraft:bone_meal'] = {
        mod = 'Minecraft',
        name = 'Bone Meal',
        url = 'https://mine' .. 'craft.wiki/w/Bone_Meal',
        image = 'Bone Meal.png'
    },
    ['minecraft:book'] = {
        mod = 'Minecraft',
        name = 'Book',
        url = 'https://mine' .. 'craft.wiki/w/Book',
        image = 'Book.png'
    },
    ['minecraft:bookshelf'] = {
        mod = 'Minecraft',
        name = 'Bookshelf',
        url = 'https://mine' .. 'craft.wiki/w/Bookshelf',
        image = 'Bookshelf.png'
    },
    ['minecraft:bow'] = {
        mod = 'Minecraft',
        name = 'Bow',
        url = 'https://mine' .. 'craft.wiki/w/Bow',
        image = 'Bow.png'
    },
    ['minecraft:bowl'] = {
        mod = 'Minecraft',
        name = 'Bowl',
        url = 'https://mine' .. 'craft.wiki/w/Bowl',
        image = 'Bowl.png'
    },
    ['minecraft:brain_coral'] = {
        mod = 'Minecraft',
        name = 'Brain Coral',
        url = 'https://mine' .. 'craft.wiki/w/Brain_Coral',
        image = 'Brain Coral.png'
    },
    ['minecraft:brain_coral_block'] = {
        mod = 'Minecraft',
        name = 'Brain Coral Block',
        url = 'https://mine' .. 'craft.wiki/w/Brain_Coral_Block',
        image = 'Brain Coral Block.png'
    },
    ['minecraft:brain_coral_fan'] = {
        mod = 'Minecraft',
        name = 'Brain Coral Fan',
        url = 'https://mine' .. 'craft.wiki/w/Brain_Coral_Fan',
        image = 'Brain Coral Fan.png'
    },
    ['minecraft:bread'] = {
        mod = 'Minecraft',
        name = 'Bread',
        food = {
            hunger = 5,
            saturation = 6
        },
        url = 'https://mine' .. 'craft.wiki/w/Bread',
        image = 'Bread.png'
    },
    ['minecraft:brewing_stand'] = {
        mod = 'Minecraft',
        name = 'Brewing Stand',
        url = 'https://mine' .. 'craft.wiki/w/Brewing_Stand',
        image = 'Brewing Stand.png'
    },
    ['minecraft:brick'] = {
        mod = 'Minecraft',
        name = 'Brick',
        url = 'https://mine' .. 'craft.wiki/w/Brick',
        image = 'Brick.png'
    },
    ['minecraft:brick_slab'] = {
        mod = 'Minecraft',
        name = 'Brick Slab',
        url = 'https://mine' .. 'craft.wiki/w/Brick_Slab',
        image = 'Brick Slab.png'
    },
    ['minecraft:brick_stairs'] = {
        mod = 'Minecraft',
        name = 'Brick Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Brick_Stairs',
        image = 'Brick Stairs.png'
    },
    ['minecraft:brick_wall'] = {
        mod = 'Minecraft',
        name = 'Brick Wall',
        url = 'https://mine' .. 'craft.wiki/w/Brick_Wall',
        image = 'Brick Wall.png'
    },
    ['minecraft:bricks'] = {
        mod = 'Minecraft',
        name = 'Bricks',
        url = 'https://mine' .. 'craft.wiki/w/Bricks',
        image = 'Bricks.png'
    },
    ['minecraft:brown_banner'] = {
        mod = 'Minecraft',
        name = 'Brown Banner',
        url = 'https://mine' .. 'craft.wiki/w/Brown_Banner',
        image = 'Brown Banner.png'
    },
    ['minecraft:brown_bed'] = {
        mod = 'Minecraft',
        name = 'Brown Bed',
        url = 'https://mine' .. 'craft.wiki/w/Brown_Bed',
        image = 'Brown Bed.png'
    },
    ['minecraft:brown_candle'] = {
        mod = 'Minecraft',
        name = 'Brown Candle',
        url = 'https://mine' .. 'craft.wiki/w/Brown_Candle',
        image = 'Brown Candle.png'
    },
    ['minecraft:brown_carpet'] = {
        mod = 'Minecraft',
        name = 'Brown Carpet',
        url = 'https://mine' .. 'craft.wiki/w/Brown_Carpet',
        image = 'Brown Carpet.png'
    },
    ['minecraft:brown_concrete'] = {
        mod = 'Minecraft',
        name = 'Brown Concrete',
        url = 'https://mine' .. 'craft.wiki/w/Brown_Concrete',
        image = 'Brown Concrete.png'
    },
    ['minecraft:brown_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'Brown Concrete Powder',
        url = 'https://mine' .. 'craft.wiki/w/Brown_Concrete_Powder',
        image = 'Brown Concrete Powder.png'
    },
    ['minecraft:brown_dye'] = {
        mod = 'Minecraft',
        name = 'Brown Dye',
        url = 'https://mine' .. 'craft.wiki/w/Brown_Dye',
        image = 'Brown Dye.png'
    },
    ['minecraft:brown_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'Brown Glazed Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Brown_Glazed_Terracotta',
        image = 'Brown Glazed Terracotta.png'
    },
    ['minecraft:brown_mushroom'] = {
        mod = 'Minecraft',
        name = 'Brown Mushroom',
        url = 'https://mine' .. 'craft.wiki/w/Brown_Mushroom',
        image = 'Brown Mushroom.png'
    },
    ['minecraft:brown_mushroom_block'] = {
        mod = 'Minecraft',
        name = 'Brown Mushroom Block',
        url = 'https://mine' .. 'craft.wiki/w/Brown_Mushroom_Block',
        image = 'Brown Mushroom Block.png'
    },
    ['minecraft:brown_shulker_box'] = {
        mod = 'Minecraft',
        name = 'Brown Shulker Box',
        url = 'https://mine' .. 'craft.wiki/w/Brown_Shulker_Box',
        image = 'Brown Shulker Box.png'
    },
    ['minecraft:brown_stained_glass'] = {
        mod = 'Minecraft',
        name = 'Brown Stained Glass',
        url = 'https://mine' .. 'craft.wiki/w/Brown_Stained_Glass',
        image = 'Brown Stained Glass.png'
    },
    ['minecraft:brown_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'Brown Stained Glass Pane',
        url = 'https://mine' .. 'craft.wiki/w/Brown_Stained_Glass_Pane',
        image = 'Brown Stained Glass Pane.png'
    },
    ['minecraft:brown_terracotta'] = {
        mod = 'Minecraft',
        name = 'Brown Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Brown_Terracotta',
        image = 'Brown Terracotta.png'
    },
    ['minecraft:brown_wool'] = {
        mod = 'Minecraft',
        name = 'Brown Wool',
        url = 'https://mine' .. 'craft.wiki/w/Brown_Wool',
        image = 'Brown Wool.png'
    },
    ['minecraft:bubble_coral'] = {
        mod = 'Minecraft',
        name = 'Bubble Coral',
        url = 'https://mine' .. 'craft.wiki/w/Bubble_Coral',
        image = 'Bubble Coral.png'
    },
    ['minecraft:bubble_coral_block'] = {
        mod = 'Minecraft',
        name = 'Bubble Coral Block',
        url = 'https://mine' .. 'craft.wiki/w/Bubble_Coral_Block',
        image = 'Bubble Coral Block.png'
    },
    ['minecraft:bubble_coral_fan'] = {
        mod = 'Minecraft',
        name = 'Bubble Coral Fan',
        url = 'https://mine' .. 'craft.wiki/w/Bubble_Coral_Fan',
        image = 'Bubble Coral Fan.png'
    },
    ['minecraft:bucket'] = {
        mod = 'Minecraft',
        name = 'Bucket',
        url = 'https://mine' .. 'craft.wiki/w/Bucket',
        image = 'Bucket.png'
    },
    ['minecraft:budding_amethyst'] = {
        mod = 'Minecraft',
        name = 'Budding Amethyst',
        url = 'https://mine' .. 'craft.wiki/w/Budding_Amethyst',
        image = 'Budding Amethyst.png'
    },
    ['minecraft:bundle'] = {
        mod = 'Minecraft',
        name = 'Bundle',
        url = 'https://mine' .. 'craft.wiki/w/Bundle',
        image = 'Bundle.png'
    },
    ['minecraft:cactus'] = {
        mod = 'Minecraft',
        name = 'Cactus',
        url = 'https://mine' .. 'craft.wiki/w/Cactus',
        image = 'Cactus.png'
    },
    ['minecraft:cake'] = {
        mod = 'Minecraft',
        name = 'Cake',
        food = {
            hunger = 2,
            saturation = 0.4
        },
        url = 'https://mine' .. 'craft.wiki/w/Cake',
        image = 'Cake.png'
    },
    ['minecraft:calcite'] = {
        mod = 'Minecraft',
        name = 'Calcite',
        url = 'https://mine' .. 'craft.wiki/w/Calcite',
        image = 'Calcite.png'
    },
    ['minecraft:campfire'] = {
        mod = 'Minecraft',
        name = 'Campfire',
        url = 'https://mine' .. 'craft.wiki/w/Campfire',
        image = 'Campfire.png'
    },
    ['minecraft:candle'] = {
        mod = 'Minecraft',
        name = 'Candle',
        url = 'https://mine' .. 'craft.wiki/w/Candle',
        image = 'Candle.png'
    },
    ['minecraft:carrot'] = {
        mod = 'Minecraft',
        name = 'Carrot',
        food = {
            hunger = 3,
            saturation = 3.6
        },
        url = 'https://mine' .. 'craft.wiki/w/Carrot',
        image = 'Carrot.png'
    },
    ['minecraft:carrot_on_a_stick'] = {
        mod = 'Minecraft',
        name = 'Carrot on a Stick',
        url = 'https://mine' .. 'craft.wiki/w/Carrot_on_a_Stick',
        image = 'Carrot on a Stick.png'
    },
    ['minecraft:cartography_table'] = {
        mod = 'Minecraft',
        name = 'Cartography Table',
        url = 'https://mine' .. 'craft.wiki/w/Cartography_Table',
        image = 'Cartography Table.png'
    },
    ['minecraft:carved_pumpkin'] = {
        mod = 'Minecraft',
        name = 'Carved Pumpkin',
        url = 'https://mine' .. 'craft.wiki/w/Carved_Pumpkin',
        image = 'Carved Pumpkin.png'
    },
    ['minecraft:cat_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Cat Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Cat_Spawn_Egg',
        image = 'Cat Spawn Egg.png'
    },
    ['minecraft:cauldron'] = {
        mod = 'Minecraft',
        name = 'Cauldron',
        url = 'https://mine' .. 'craft.wiki/w/Cauldron',
        image = 'Cauldron.png'
    },
    ['minecraft:cave_spider_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Cave Spider Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Cave_Spider_Spawn_Egg',
        image = 'Cave Spider Spawn Egg.png'
    },
    ['minecraft:chain'] = {
        mod = 'Minecraft',
        name = 'Chain',
        url = 'https://mine' .. 'craft.wiki/w/Chain',
        image = 'Chain.png'
    },
    ['minecraft:chain_command_block'] = {
        mod = 'Minecraft',
        name = 'Chain Command Block',
        url = 'https://mine' .. 'craft.wiki/w/Chain_Command_Block',
        image = 'Chain Command Block.png'
    },
    ['minecraft:chainmail_boots'] = {
        mod = 'Minecraft',
        name = 'Chainmail Boots',
        url = 'https://mine' .. 'craft.wiki/w/Chainmail_Boots',
        image = 'Chainmail Boots.png'
    },
    ['minecraft:chainmail_chestplate'] = {
        mod = 'Minecraft',
        name = 'Chainmail Chestplate',
        url = 'https://mine' .. 'craft.wiki/w/Chainmail_Chestplate',
        image = 'Chainmail Chestplate.png'
    },
    ['minecraft:chainmail_helmet'] = {
        mod = 'Minecraft',
        name = 'Chainmail Helmet',
        url = 'https://mine' .. 'craft.wiki/w/Chainmail_Helmet',
        image = 'Chainmail Helmet.png'
    },
    ['minecraft:chainmail_leggings'] = {
        mod = 'Minecraft',
        name = 'Chainmail Leggings',
        url = 'https://mine' .. 'craft.wiki/w/Chainmail_Leggings',
        image = 'Chainmail Leggings.png'
    },
    ['minecraft:charcoal'] = {
        mod = 'Minecraft',
        name = 'Charcoal',
        url = 'https://mine' .. 'craft.wiki/w/Charcoal',
        image = 'Charcoal.png'
    },
    ['minecraft:chest'] = {
        mod = 'Minecraft',
        name = 'Chest',
        url = 'https://mine' .. 'craft.wiki/w/Chest',
        image = 'Chest.png'
    },
    ['minecraft:chest_minecart'] = {
        mod = 'Minecraft',
        name = 'Minecart with Chest',
        url = 'https://mine' .. 'craft.wiki/w/Minecart_with_Chest',
        image = 'Minecart with Chest.png'
    },
    ['minecraft:chicken'] = {
        mod = 'Minecraft',
        name = 'Raw Chicken',
        food = {
            hunger = 2,
            saturation = 1.2
        },
        url = 'https://mine' .. 'craft.wiki/w/Raw_Chicken',
        image = 'Raw Chicken.png'
    },
    ['minecraft:chicken_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Chicken Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Chicken_Spawn_Egg',
        image = 'Chicken Spawn Egg.png'
    },
    ['minecraft:chipped_anvil'] = {
        mod = 'Minecraft',
        name = 'Chipped Anvil',
        url = 'https://mine' .. 'craft.wiki/w/Chipped_Anvil',
        image = 'Chipped Anvil.png'
    },
    ['minecraft:chiseled_deepslate'] = {
        mod = 'Minecraft',
        name = 'Chiseled Deepslate',
        url = 'https://mine' .. 'craft.wiki/w/Chiseled_Deepslate',
        image = 'Chiseled Deepslate.png'
    },
    ['minecraft:chiseled_nether_bricks'] = {
        mod = 'Minecraft',
        name = 'Chiseled Nether Bricks',
        url = 'https://mine' .. 'craft.wiki/w/Chiseled_Nether_Bricks',
        image = 'Chiseled Nether Bricks.png'
    },
    ['minecraft:chiseled_polished_blackstone'] = {
        mod = 'Minecraft',
        name = 'Chiseled Polished Blackstone',
        url = 'https://mine' .. 'craft.wiki/w/Chiseled_Polished_Blackstone',
        image = 'Chiseled Polished Blackstone.png'
    },
    ['minecraft:chiseled_quartz_block'] = {
        mod = 'Minecraft',
        name = 'Chiseled Quartz Block',
        url = 'https://mine' .. 'craft.wiki/w/Chiseled_Quartz_Block',
        image = 'Chiseled Quartz Block.png'
    },
    ['minecraft:chiseled_red_sandstone'] = {
        mod = 'Minecraft',
        name = 'Chiseled Red Sandstone',
        url = 'https://mine' .. 'craft.wiki/w/Chiseled_Red_Sandstone',
        image = 'Chiseled Red Sandstone.png'
    },
    ['minecraft:chiseled_sandstone'] = {
        mod = 'Minecraft',
        name = 'Chiseled Sandstone',
        url = 'https://mine' .. 'craft.wiki/w/Chiseled_Sandstone',
        image = 'Chiseled Sandstone.png'
    },
    ['minecraft:chiseled_stone_bricks'] = {
        mod = 'Minecraft',
        name = 'Chiseled Stone Bricks',
        url = 'https://mine' .. 'craft.wiki/w/Chiseled_Stone_Bricks',
        image = 'Chiseled Stone Bricks.png'
    },
    ['minecraft:chorus_flower'] = {
        mod = 'Minecraft',
        name = 'Chorus Flower',
        url = 'https://mine' .. 'craft.wiki/w/Chorus_Flower',
        image = 'Chorus Flower.png'
    },
    ['minecraft:chorus_fruit'] = {
        mod = 'Minecraft',
        name = 'Chorus Fruit',
        food = {
            hunger = 4,
            saturation = 2.4
        },
        url = 'https://mine' .. 'craft.wiki/w/Chorus_Fruit',
        image = 'Chorus Fruit.png'
    },
    ['minecraft:chorus_plant'] = {
        mod = 'Minecraft',
        name = 'Chorus Plant',
        url = 'https://mine' .. 'craft.wiki/w/Chorus_Plant',
        image = 'Chorus Plant.png'
    },
    ['minecraft:clay'] = {
        mod = 'Minecraft',
        name = 'Clay',
        url = 'https://mine' .. 'craft.wiki/w/Clay',
        image = 'Clay.png'
    },
    ['minecraft:clay_ball'] = {
        mod = 'Minecraft',
        name = 'Clay Ball',
        url = 'https://mine' .. 'craft.wiki/w/Clay_Ball',
        image = 'Clay Ball.png'
    },
    ['minecraft:clock'] = {
        mod = 'Minecraft',
        name = 'Clock',
        url = 'https://mine' .. 'craft.wiki/w/Clock',
        image = 'Clock.png'
    },
    ['minecraft:coal'] = {
        mod = 'Minecraft',
        name = 'Coal',
        url = 'https://mine' .. 'craft.wiki/w/Coal',
        image = 'Coal.png'
    },
    ['minecraft:coal_block'] = {
        mod = 'Minecraft',
        name = 'Block of Coal',
        url = 'https://mine' .. 'craft.wiki/w/Block_of_Coal',
        image = 'Block of Coal.png'
    },
    ['minecraft:coal_ore'] = {
        mod = 'Minecraft',
        name = 'Coal Ore',
        url = 'https://mine' .. 'craft.wiki/w/Coal_Ore',
        image = 'Coal Ore.png'
    },
    ['minecraft:coarse_dirt'] = {
        mod = 'Minecraft',
        name = 'Coarse Dirt',
        url = 'https://mine' .. 'craft.wiki/w/Coarse_Dirt',
        image = 'Coarse Dirt.png'
    },
    ['minecraft:cobbled_deepslate'] = {
        mod = 'Minecraft',
        name = 'Cobbled Deepslate',
        url = 'https://mine' .. 'craft.wiki/w/Cobbled_Deepslate',
        image = 'Cobbled Deepslate.png'
    },
    ['minecraft:cobbled_deepslate_slab'] = {
        mod = 'Minecraft',
        name = 'Cobbled Deepslate Slab',
        url = 'https://mine' .. 'craft.wiki/w/Cobbled_Deepslate_Slab',
        image = 'Cobbled Deepslate Slab.png'
    },
    ['minecraft:cobbled_deepslate_stairs'] = {
        mod = 'Minecraft',
        name = 'Cobbled Deepslate Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Cobbled_Deepslate_Stairs',
        image = 'Cobbled Deepslate Stairs.png'
    },
    ['minecraft:cobbled_deepslate_wall'] = {
        mod = 'Minecraft',
        name = 'Cobbled Deepslate Wall',
        url = 'https://mine' .. 'craft.wiki/w/Cobbled_Deepslate_Wall',
        image = 'Cobbled Deepslate Wall.png'
    },
    ['minecraft:cobblestone'] = {
        mod = 'Minecraft',
        name = 'Cobblestone',
        url = 'https://mine' .. 'craft.wiki/w/Cobblestone',
        image = 'Cobblestone.png'
    },
    ['minecraft:cobblestone_slab'] = {
        mod = 'Minecraft',
        name = 'Cobblestone Slab',
        url = 'https://mine' .. 'craft.wiki/w/Cobblestone_Slab',
        image = 'Cobblestone Slab.png'
    },
    ['minecraft:cobblestone_stairs'] = {
        mod = 'Minecraft',
        name = 'Cobblestone Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Cobblestone_Stairs',
        image = 'Cobblestone Stairs.png'
    },
    ['minecraft:cobblestone_wall'] = {
        mod = 'Minecraft',
        name = 'Cobblestone Wall',
        url = 'https://mine' .. 'craft.wiki/w/Cobblestone_Wall',
        image = 'Cobblestone Wall.png'
    },
    ['minecraft:cobweb'] = {
        mod = 'Minecraft',
        name = 'Cobweb',
        url = 'https://mine' .. 'craft.wiki/w/Cobweb',
        image = 'Cobweb.png'
    },
    ['minecraft:cocoa_beans'] = {
        mod = 'Minecraft',
        name = 'Cocoa Beans',
        url = 'https://mine' .. 'craft.wiki/w/Cocoa_Beans',
        image = 'Cocoa Beans.png'
    },
    ['minecraft:cod'] = {
        mod = 'Minecraft',
        name = 'Raw Cod',
        food = {
            hunger = 2,
            saturation = 0.4
        },
        url = 'https://mine' .. 'craft.wiki/w/Raw_Cod',
        image = 'Raw Cod.png'
    },
    ['minecraft:cod_bucket'] = {
        mod = 'Minecraft',
        name = 'Bucket of Cod',
        url = 'https://mine' .. 'craft.wiki/w/Bucket_of_Cod',
        image = 'Bucket of Cod.png'
    },
    ['minecraft:cod_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Cod Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Cod_Spawn_Egg',
        image = 'Cod Spawn Egg.png'
    },
    ['minecraft:command_block'] = {
        mod = 'Minecraft',
        name = 'Command Block',
        url = 'https://mine' .. 'craft.wiki/w/Command_Block',
        image = 'Command Block.png'
    },
    ['minecraft:command_block_minecart'] = {
        mod = 'Minecraft',
        name = 'Minecart with Command Block',
        url = 'https://mine' .. 'craft.wiki/w/Minecart_with_Command_Block',
        image = 'Minecart with Command Block.png'
    },
    ['minecraft:comparator'] = {
        mod = 'Minecraft',
        name = 'Redstone Comparator',
        url = 'https://mine' .. 'craft.wiki/w/Redstone_Comparator',
        image = 'Redstone Comparator.png'
    },
    ['minecraft:compass'] = {
        mod = 'Minecraft',
        name = 'Compass',
        url = 'https://mine' .. 'craft.wiki/w/Compass',
        image = 'Compass.png'
    },
    ['minecraft:composter'] = {
        mod = 'Minecraft',
        name = 'Composter',
        url = 'https://mine' .. 'craft.wiki/w/Composter',
        image = 'Composter.png'
    },
    ['minecraft:conduit'] = {
        mod = 'Minecraft',
        name = 'Conduit',
        url = 'https://mine' .. 'craft.wiki/w/Conduit',
        image = 'Conduit.png'
    },
    ['minecraft:cooked_beef'] = {
        mod = 'Minecraft',
        name = 'Steak',
        food = {
            hunger = 8,
            saturation = 12.8
        },
        url = 'https://mine' .. 'craft.wiki/w/Steak',
        image = 'Steak.png'
    },
    ['minecraft:cooked_chicken'] = {
        mod = 'Minecraft',
        name = 'Cooked Chicken',
        food = {
            hunger = 6,
            saturation = 7.2
        },
        url = 'https://mine' .. 'craft.wiki/w/Cooked_Chicken',
        image = 'Cooked Chicken.png'
    },
    ['minecraft:cooked_cod'] = {
        mod = 'Minecraft',
        name = 'Cooked Cod',
        food = {
            hunger = 5,
            saturation = 6
        },
        url = 'https://mine' .. 'craft.wiki/w/Cooked_Cod',
        image = 'Cooked Cod.png'
    },
    ['minecraft:cooked_mutton'] = {
        mod = 'Minecraft',
        name = 'Cooked Mutton',
        food = {
            hunger = 6,
            saturation = 9.6
        },
        url = 'https://mine' .. 'craft.wiki/w/Cooked_Mutton',
        image = 'Cooked Mutton.png'
    },
    ['minecraft:cooked_porkchop'] = {
        mod = 'Minecraft',
        name = 'Cooked Porkchop',
        food = {
            hunger = 8,
            saturation = 12.8
        },
        url = 'https://mine' .. 'craft.wiki/w/Cooked_Porkchop',
        image = 'Cooked Porkchop.png'
    },
    ['minecraft:cooked_rabbit'] = {
        mod = 'Minecraft',
        name = 'Cooked Rabbit',
        food = {
            hunger = 5,
            saturation = 6
        },
        url = 'https://mine' .. 'craft.wiki/w/Cooked_Rabbit',
        image = 'Cooked Rabbit.png'
    },
    ['minecraft:cooked_salmon'] = {
        mod = 'Minecraft',
        name = 'Cooked Salmon',
        food = {
            hunger = 6,
            saturation = 9.6
        },
        url = 'https://mine' .. 'craft.wiki/w/Cooked_Salmon',
        image = 'Cooked Salmon.png'
    },
    ['minecraft:cookie'] = {
        mod = 'Minecraft',
        name = 'Cookie',
        food = {
            hunger = 2,
            saturation = 0.4
        },
        url = 'https://mine' .. 'craft.wiki/w/Cookie',
        image = 'Cookie.png'
    },
    ['minecraft:copper_block'] = {
        mod = 'Minecraft',
        name = 'Block of Copper',
        url = 'https://mine' .. 'craft.wiki/w/Block_of_Copper',
        image = 'Block of Copper.png'
    },
    ['minecraft:copper_ingot'] = {
        mod = 'Minecraft',
        name = 'Copper Ingot',
        url = 'https://mine' .. 'craft.wiki/w/Copper_Ingot',
        image = 'Copper Ingot.png'
    },
    ['minecraft:copper_ore'] = {
        mod = 'Minecraft',
        name = 'Copper Ore',
        url = 'https://mine' .. 'craft.wiki/w/Copper_Ore',
        image = 'Copper Ore.png'
    },
    ['minecraft:cornflower'] = {
        mod = 'Minecraft',
        name = 'Cornflower',
        url = 'https://mine' .. 'craft.wiki/w/Cornflower',
        image = 'Cornflower.png'
    },
    ['minecraft:cow_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Cow Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Cow_Spawn_Egg',
        image = 'Cow Spawn Egg.png'
    },
    ['minecraft:cracked_deepslate_bricks'] = {
        mod = 'Minecraft',
        name = 'Cracked Deepslate Bricks',
        url = 'https://mine' .. 'craft.wiki/w/Cracked_Deepslate_Bricks',
        image = 'Cracked Deepslate Bricks.png'
    },
    ['minecraft:cracked_deepslate_tiles'] = {
        mod = 'Minecraft',
        name = 'Cracked Deepslate Tiles',
        url = 'https://mine' .. 'craft.wiki/w/Cracked_Deepslate_Tiles',
        image = 'Cracked Deepslate Tiles.png'
    },
    ['minecraft:cracked_nether_bricks'] = {
        mod = 'Minecraft',
        name = 'Cracked Nether Bricks',
        url = 'https://mine' .. 'craft.wiki/w/Cracked_Nether_Bricks',
        image = 'Cracked Nether Bricks.png'
    },
    ['minecraft:cracked_polished_blackstone_bricks'] = {
        mod = 'Minecraft',
        name = 'Cracked Polished Blackstone Bricks',
        url = 'https://mine' .. 'craft.wiki/w/Cracked_Polished_Blackstone_Bricks',
        image = 'Cracked Polished Blackstone Bricks.png'
    },
    ['minecraft:cracked_stone_bricks'] = {
        mod = 'Minecraft',
        name = 'Cracked Stone Bricks',
        url = 'https://mine' .. 'craft.wiki/w/Cracked_Stone_Bricks',
        image = 'Cracked Stone Bricks.png'
    },
    ['minecraft:crafting_table'] = {
        mod = 'Minecraft',
        name = 'Crafting Table',
        url = 'https://mine' .. 'craft.wiki/w/Crafting_Table',
        image = 'Crafting Table.png'
    },
    ['minecraft:creeper_banner_pattern'] = {
        mod = 'Minecraft',
        name = 'Creeper Charge Banner Pattern',
        url = 'https://mine' .. 'craft.wiki/w/Creeper_Charge_Banner_Pattern',
        image = 'Creeper Charge Banner Pattern.png'
    },
    ['minecraft:creeper_head'] = {
        mod = 'Minecraft',
        name = 'Creeper Head',
        url = 'https://mine' .. 'craft.wiki/w/Creeper_Head',
        image = 'Creeper Head.png'
    },
    ['minecraft:creeper_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Creeper Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Creeper_Spawn_Egg',
        image = 'Creeper Spawn Egg.png'
    },
    ['minecraft:crimson_button'] = {
        mod = 'Minecraft',
        name = 'Crimson Button',
        url = 'https://mine' .. 'craft.wiki/w/Crimson_Button',
        image = 'Crimson Button.png'
    },
    ['minecraft:crimson_door'] = {
        mod = 'Minecraft',
        name = 'Crimson Door',
        url = 'https://mine' .. 'craft.wiki/w/Crimson_Door',
        image = 'Crimson Door.png'
    },
    ['minecraft:crimson_fence'] = {
        mod = 'Minecraft',
        name = 'Crimson Fence',
        url = 'https://mine' .. 'craft.wiki/w/Crimson_Fence',
        image = 'Crimson Fence.png'
    },
    ['minecraft:crimson_fence_gate'] = {
        mod = 'Minecraft',
        name = 'Crimson Fence Gate',
        url = 'https://mine' .. 'craft.wiki/w/Crimson_Fence_Gate',
        image = 'Crimson Fence Gate.png'
    },
    ['minecraft:crimson_fungus'] = {
        mod = 'Minecraft',
        name = 'Crimson Fungus',
        url = 'https://mine' .. 'craft.wiki/w/Crimson_Fungus',
        image = 'Crimson Fungus.png'
    },
    ['minecraft:crimson_hyphae'] = {
        mod = 'Minecraft',
        name = 'Crimson Hyphae',
        url = 'https://mine' .. 'craft.wiki/w/Crimson_Hyphae',
        image = 'Crimson Hyphae.png'
    },
    ['minecraft:crimson_nylium'] = {
        mod = 'Minecraft',
        name = 'Crimson Nylium',
        url = 'https://mine' .. 'craft.wiki/w/Crimson_Nylium',
        image = 'Crimson Nylium.png'
    },
    ['minecraft:crimson_planks'] = {
        mod = 'Minecraft',
        name = 'Crimson Planks',
        url = 'https://mine' .. 'craft.wiki/w/Crimson_Planks',
        image = 'Crimson Planks.png'
    },
    ['minecraft:crimson_pressure_plate'] = {
        mod = 'Minecraft',
        name = 'Crimson Pressure Plate',
        url = 'https://mine' .. 'craft.wiki/w/Crimson_Pressure_Plate',
        image = 'Crimson Pressure Plate.png'
    },
    ['minecraft:crimson_roots'] = {
        mod = 'Minecraft',
        name = 'Crimson Roots',
        url = 'https://mine' .. 'craft.wiki/w/Crimson_Roots',
        image = 'Crimson Roots.png'
    },
    ['minecraft:crimson_sign'] = {
        mod = 'Minecraft',
        name = 'Crimson Sign',
        url = 'https://mine' .. 'craft.wiki/w/Crimson_Sign',
        image = 'Crimson Sign.png'
    },
    ['minecraft:crimson_slab'] = {
        mod = 'Minecraft',
        name = 'Crimson Slab',
        url = 'https://mine' .. 'craft.wiki/w/Crimson_Slab',
        image = 'Crimson Slab.png'
    },
    ['minecraft:crimson_stairs'] = {
        mod = 'Minecraft',
        name = 'Crimson Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Crimson_Stairs',
        image = 'Crimson Stairs.png'
    },
    ['minecraft:crimson_stem'] = {
        mod = 'Minecraft',
        name = 'Crimson Stem',
        url = 'https://mine' .. 'craft.wiki/w/Crimson_Stem',
        image = 'Crimson Stem.png'
    },
    ['minecraft:crimson_trapdoor'] = {
        mod = 'Minecraft',
        name = 'Crimson Trapdoor',
        url = 'https://mine' .. 'craft.wiki/w/Crimson_Trapdoor',
        image = 'Crimson Trapdoor.png'
    },
    ['minecraft:crossbow'] = {
        mod = 'Minecraft',
        name = 'Crossbow',
        url = 'https://mine' .. 'craft.wiki/w/Crossbow',
        image = 'Crossbow.png'
    },
    ['minecraft:crying_obsidian'] = {
        mod = 'Minecraft',
        name = 'Crying Obsidian',
        url = 'https://mine' .. 'craft.wiki/w/Crying_Obsidian',
        image = 'Crying Obsidian.png'
    },
    ['minecraft:cut_copper'] = {
        mod = 'Minecraft',
        name = 'Cut Copper',
        url = 'https://mine' .. 'craft.wiki/w/Cut_Copper',
        image = 'Cut Copper.png'
    },
    ['minecraft:cut_copper_slab'] = {
        mod = 'Minecraft',
        name = 'Cut Copper Slab',
        url = 'https://mine' .. 'craft.wiki/w/Cut_Copper_Slab',
        image = 'Cut Copper Slab.png'
    },
    ['minecraft:cut_copper_stairs'] = {
        mod = 'Minecraft',
        name = 'Cut Copper Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Cut_Copper_Stairs',
        image = 'Cut Copper Stairs.png'
    },
    ['minecraft:cut_red_sandstone'] = {
        mod = 'Minecraft',
        name = 'Cut Red Sandstone',
        url = 'https://mine' .. 'craft.wiki/w/Cut_Red_Sandstone',
        image = 'Cut Red Sandstone.png'
    },
    ['minecraft:cut_red_sandstone_slab'] = {
        mod = 'Minecraft',
        name = 'Cut Red Sandstone Slab',
        url = 'https://mine' .. 'craft.wiki/w/Cut_Red_Sandstone_Slab',
        image = 'Cut Red Sandstone Slab.png'
    },
    ['minecraft:cut_sandstone'] = {
        mod = 'Minecraft',
        name = 'Cut Sandstone',
        url = 'https://mine' .. 'craft.wiki/w/Cut_Sandstone',
        image = 'Cut Sandstone.png'
    },
    ['minecraft:cut_sandstone_slab'] = {
        mod = 'Minecraft',
        name = 'Cut Sandstone Slab',
        url = 'https://mine' .. 'craft.wiki/w/Cut_Sandstone_Slab',
        image = 'Cut Sandstone Slab.png'
    },
    ['minecraft:cyan_banner'] = {
        mod = 'Minecraft',
        name = 'Cyan Banner',
        url = 'https://mine' .. 'craft.wiki/w/Cyan_Banner',
        image = 'Cyan Banner.png'
    },
    ['minecraft:cyan_bed'] = {
        mod = 'Minecraft',
        name = 'Cyan Bed',
        url = 'https://mine' .. 'craft.wiki/w/Cyan_Bed',
        image = 'Cyan Bed.png'
    },
    ['minecraft:cyan_candle'] = {
        mod = 'Minecraft',
        name = 'Cyan Candle',
        url = 'https://mine' .. 'craft.wiki/w/Cyan_Candle',
        image = 'Cyan Candle.png'
    },
    ['minecraft:cyan_carpet'] = {
        mod = 'Minecraft',
        name = 'Cyan Carpet',
        url = 'https://mine' .. 'craft.wiki/w/Cyan_Carpet',
        image = 'Cyan Carpet.png'
    },
    ['minecraft:cyan_concrete'] = {
        mod = 'Minecraft',
        name = 'Cyan Concrete',
        url = 'https://mine' .. 'craft.wiki/w/Cyan_Concrete',
        image = 'Cyan Concrete.png'
    },
    ['minecraft:cyan_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'Cyan Concrete Powder',
        url = 'https://mine' .. 'craft.wiki/w/Cyan_Concrete_Powder',
        image = 'Cyan Concrete Powder.png'
    },
    ['minecraft:cyan_dye'] = {
        mod = 'Minecraft',
        name = 'Cyan Dye',
        url = 'https://mine' .. 'craft.wiki/w/Cyan_Dye',
        image = 'Cyan Dye.png'
    },
    ['minecraft:cyan_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'Cyan Glazed Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Cyan_Glazed_Terracotta',
        image = 'Cyan Glazed Terracotta.png'
    },
    ['minecraft:cyan_shulker_box'] = {
        mod = 'Minecraft',
        name = 'Cyan Shulker Box',
        url = 'https://mine' .. 'craft.wiki/w/Cyan_Shulker_Box',
        image = 'Cyan Shulker Box.png'
    },
    ['minecraft:cyan_stained_glass'] = {
        mod = 'Minecraft',
        name = 'Cyan Stained Glass',
        url = 'https://mine' .. 'craft.wiki/w/Cyan_Stained_Glass',
        image = 'Cyan Stained Glass.png'
    },
    ['minecraft:cyan_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'Cyan Stained Glass Pane',
        url = 'https://mine' .. 'craft.wiki/w/Cyan_Stained_Glass_Pane',
        image = 'Cyan Stained Glass Pane.png'
    },
    ['minecraft:cyan_terracotta'] = {
        mod = 'Minecraft',
        name = 'Cyan Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Cyan_Terracotta',
        image = 'Cyan Terracotta.png'
    },
    ['minecraft:cyan_wool'] = {
        mod = 'Minecraft',
        name = 'Cyan Wool',
        url = 'https://mine' .. 'craft.wiki/w/Cyan_Wool',
        image = 'Cyan Wool.png'
    },
    ['minecraft:damaged_anvil'] = {
        mod = 'Minecraft',
        name = 'Damaged Anvil',
        url = 'https://mine' .. 'craft.wiki/w/Damaged_Anvil',
        image = 'Damaged Anvil.png'
    },
    ['minecraft:dandelion'] = {
        mod = 'Minecraft',
        name = 'Dandelion',
        url = 'https://mine' .. 'craft.wiki/w/Dandelion',
        image = 'Dandelion.png'
    },
    ['minecraft:dark_oak_boat'] = {
        mod = 'Minecraft',
        name = 'Dark Oak Boat',
        url = 'https://mine' .. 'craft.wiki/w/Dark_Oak_Boat',
        image = 'Dark Oak Boat.png'
    },
    ['minecraft:dark_oak_button'] = {
        mod = 'Minecraft',
        name = 'Dark Oak Button',
        url = 'https://mine' .. 'craft.wiki/w/Dark_Oak_Button',
        image = 'Dark Oak Button.png'
    },
    ['minecraft:dark_oak_door'] = {
        mod = 'Minecraft',
        name = 'Dark Oak Door',
        url = 'https://mine' .. 'craft.wiki/w/Dark_Oak_Door',
        image = 'Dark Oak Door.png'
    },
    ['minecraft:dark_oak_fence'] = {
        mod = 'Minecraft',
        name = 'Dark Oak Fence',
        url = 'https://mine' .. 'craft.wiki/w/Dark_Oak_Fence',
        image = 'Dark Oak Fence.png'
    },
    ['minecraft:dark_oak_fence_gate'] = {
        mod = 'Minecraft',
        name = 'Dark Oak Fence Gate',
        url = 'https://mine' .. 'craft.wiki/w/Dark_Oak_Fence_Gate',
        image = 'Dark Oak Fence Gate.png'
    },
    ['minecraft:dark_oak_leaves'] = {
        mod = 'Minecraft',
        name = 'Dark Oak Leaves',
        url = 'https://mine' .. 'craft.wiki/w/Dark_Oak_Leaves',
        image = 'Dark Oak Leaves.png'
    },
    ['minecraft:dark_oak_log'] = {
        mod = 'Minecraft',
        name = 'Dark Oak Log',
        url = 'https://mine' .. 'craft.wiki/w/Dark_Oak_Log',
        image = 'Dark Oak Log.png'
    },
    ['minecraft:dark_oak_planks'] = {
        mod = 'Minecraft',
        name = 'Dark Oak Planks',
        url = 'https://mine' .. 'craft.wiki/w/Dark_Oak_Planks',
        image = 'Dark Oak Planks.png'
    },
    ['minecraft:dark_oak_pressure_plate'] = {
        mod = 'Minecraft',
        name = 'Dark Oak Pressure Plate',
        url = 'https://mine' .. 'craft.wiki/w/Dark_Oak_Pressure_Plate',
        image = 'Dark Oak Pressure Plate.png'
    },
    ['minecraft:dark_oak_sapling'] = {
        mod = 'Minecraft',
        name = 'Dark Oak Sapling',
        url = 'https://mine' .. 'craft.wiki/w/Dark_Oak_Sapling',
        image = 'Dark Oak Sapling.png'
    },
    ['minecraft:dark_oak_sign'] = {
        mod = 'Minecraft',
        name = 'Dark Oak Sign',
        url = 'https://mine' .. 'craft.wiki/w/Dark_Oak_Sign',
        image = 'Dark Oak Sign.png'
    },
    ['minecraft:dark_oak_slab'] = {
        mod = 'Minecraft',
        name = 'Dark Oak Slab',
        url = 'https://mine' .. 'craft.wiki/w/Dark_Oak_Slab',
        image = 'Dark Oak Slab.png'
    },
    ['minecraft:dark_oak_stairs'] = {
        mod = 'Minecraft',
        name = 'Dark Oak Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Dark_Oak_Stairs',
        image = 'Dark Oak Stairs.png'
    },
    ['minecraft:dark_oak_trapdoor'] = {
        mod = 'Minecraft',
        name = 'Dark Oak Trapdoor',
        url = 'https://mine' .. 'craft.wiki/w/Dark_Oak_Trapdoor',
        image = 'Dark Oak Trapdoor.png'
    },
    ['minecraft:dark_oak_wood'] = {
        mod = 'Minecraft',
        name = 'Dark Oak Wood',
        url = 'https://mine' .. 'craft.wiki/w/Dark_Oak_Wood',
        image = 'Dark Oak Wood.png'
    },
    ['minecraft:dark_prismarine'] = {
        mod = 'Minecraft',
        name = 'Dark Prismarine',
        url = 'https://mine' .. 'craft.wiki/w/Dark_Prismarine',
        image = 'Dark Prismarine.png'
    },
    ['minecraft:dark_prismarine_slab'] = {
        mod = 'Minecraft',
        name = 'Dark Prismarine Slab',
        url = 'https://mine' .. 'craft.wiki/w/Dark_Prismarine_Slab',
        image = 'Dark Prismarine Slab.png'
    },
    ['minecraft:dark_prismarine_stairs'] = {
        mod = 'Minecraft',
        name = 'Dark Prismarine Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Dark_Prismarine_Stairs',
        image = 'Dark Prismarine Stairs.png'
    },
    ['minecraft:daylight_detector'] = {
        mod = 'Minecraft',
        name = 'Daylight Detector',
        url = 'https://mine' .. 'craft.wiki/w/Daylight_Detector',
        image = 'Daylight Detector.png'
    },
    ['minecraft:dead_brain_coral'] = {
        mod = 'Minecraft',
        name = 'Dead Brain Coral',
        url = 'https://mine' .. 'craft.wiki/w/Dead_Brain_Coral',
        image = 'Dead Brain Coral.png'
    },
    ['minecraft:dead_brain_coral_block'] = {
        mod = 'Minecraft',
        name = 'Dead Brain Coral Block',
        url = 'https://mine' .. 'craft.wiki/w/Dead_Brain_Coral_Block',
        image = 'Dead Brain Coral Block.png'
    },
    ['minecraft:dead_brain_coral_fan'] = {
        mod = 'Minecraft',
        name = 'Dead Brain Coral Fan',
        url = 'https://mine' .. 'craft.wiki/w/Dead_Brain_Coral_Fan',
        image = 'Dead Brain Coral Fan.png'
    },
    ['minecraft:dead_bubble_coral'] = {
        mod = 'Minecraft',
        name = 'Dead Bubble Coral',
        url = 'https://mine' .. 'craft.wiki/w/Dead_Bubble_Coral',
        image = 'Dead Bubble Coral.png'
    },
    ['minecraft:dead_bubble_coral_block'] = {
        mod = 'Minecraft',
        name = 'Dead Bubble Coral Block',
        url = 'https://mine' .. 'craft.wiki/w/Dead_Bubble_Coral_Block',
        image = 'Dead Bubble Coral Block.png'
    },
    ['minecraft:dead_bubble_coral_fan'] = {
        mod = 'Minecraft',
        name = 'Dead Bubble Coral Fan',
        url = 'https://mine' .. 'craft.wiki/w/Dead_Bubble_Coral_Fan',
        image = 'Dead Bubble Coral Fan.png'
    },
    ['minecraft:dead_bush'] = {
        mod = 'Minecraft',
        name = 'Dead Bush',
        url = 'https://mine' .. 'craft.wiki/w/Dead_Bush',
        image = 'Dead Bush.png'
    },
    ['minecraft:dead_fire_coral'] = {
        mod = 'Minecraft',
        name = 'Dead Fire Coral',
        url = 'https://mine' .. 'craft.wiki/w/Dead_Fire_Coral',
        image = 'Dead Fire Coral.png'
    },
    ['minecraft:dead_fire_coral_block'] = {
        mod = 'Minecraft',
        name = 'Dead Fire Coral Block',
        url = 'https://mine' .. 'craft.wiki/w/Dead_Fire_Coral_Block',
        image = 'Dead Fire Coral Block.png'
    },
    ['minecraft:dead_fire_coral_fan'] = {
        mod = 'Minecraft',
        name = 'Dead Fire Coral Fan',
        url = 'https://mine' .. 'craft.wiki/w/Dead_Fire_Coral_Fan',
        image = 'Dead Fire Coral Fan.png'
    },
    ['minecraft:dead_horn_coral'] = {
        mod = 'Minecraft',
        name = 'Dead Horn Coral',
        url = 'https://mine' .. 'craft.wiki/w/Dead_Horn_Coral',
        image = 'Dead Horn Coral.png'
    },
    ['minecraft:dead_horn_coral_block'] = {
        mod = 'Minecraft',
        name = 'Dead Horn Coral Block',
        url = 'https://mine' .. 'craft.wiki/w/Dead_Horn_Coral_Block',
        image = 'Dead Horn Coral Block.png'
    },
    ['minecraft:dead_horn_coral_fan'] = {
        mod = 'Minecraft',
        name = 'Dead Horn Coral Fan',
        url = 'https://mine' .. 'craft.wiki/w/Dead_Horn_Coral_Fan',
        image = 'Dead Horn Coral Fan.png'
    },
    ['minecraft:dead_tube_coral'] = {
        mod = 'Minecraft',
        name = 'Dead Tube Coral',
        url = 'https://mine' .. 'craft.wiki/w/Dead_Tube_Coral',
        image = 'Dead Tube Coral.png'
    },
    ['minecraft:dead_tube_coral_block'] = {
        mod = 'Minecraft',
        name = 'Dead Tube Coral Block',
        url = 'https://mine' .. 'craft.wiki/w/Dead_Tube_Coral_Block',
        image = 'Dead Tube Coral Block.png'
    },
    ['minecraft:dead_tube_coral_fan'] = {
        mod = 'Minecraft',
        name = 'Dead Tube Coral Fan',
        url = 'https://mine' .. 'craft.wiki/w/Dead_Tube_Coral_Fan',
        image = 'Dead Tube Coral Fan.png'
    },
    ['minecraft:debug_stick'] = {
        mod = 'Minecraft',
        name = 'Debug Stick',
        url = 'https://mine' .. 'craft.wiki/w/Debug_Stick',
        image = 'Debug Stick.png'
    },
    ['minecraft:deepslate'] = {
        mod = 'Minecraft',
        name = 'Deepslate',
        url = 'https://mine' .. 'craft.wiki/w/Deepslate',
        image = 'Deepslate.png'
    },
    ['minecraft:deepslate_brick_slab'] = {
        mod = 'Minecraft',
        name = 'Deepslate Brick Slab',
        url = 'https://mine' .. 'craft.wiki/w/Deepslate_Brick_Slab',
        image = 'Deepslate Brick Slab.png'
    },
    ['minecraft:deepslate_brick_stairs'] = {
        mod = 'Minecraft',
        name = 'Deepslate Brick Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Deepslate_Brick_Stairs',
        image = 'Deepslate Brick Stairs.png'
    },
    ['minecraft:deepslate_brick_wall'] = {
        mod = 'Minecraft',
        name = 'Deepslate Brick Wall',
        url = 'https://mine' .. 'craft.wiki/w/Deepslate_Brick_Wall',
        image = 'Deepslate Brick Wall.png'
    },
    ['minecraft:deepslate_bricks'] = {
        mod = 'Minecraft',
        name = 'Deepslate Bricks',
        url = 'https://mine' .. 'craft.wiki/w/Deepslate_Bricks',
        image = 'Deepslate Bricks.png'
    },
    ['minecraft:deepslate_coal_ore'] = {
        mod = 'Minecraft',
        name = 'Deepslate Coal Ore',
        url = 'https://mine' .. 'craft.wiki/w/Deepslate_Coal_Ore',
        image = 'Deepslate Coal Ore.png'
    },
    ['minecraft:deepslate_copper_ore'] = {
        mod = 'Minecraft',
        name = 'Deepslate Copper Ore',
        url = 'https://mine' .. 'craft.wiki/w/Deepslate_Copper_Ore',
        image = 'Deepslate Copper Ore.png'
    },
    ['minecraft:deepslate_diamond_ore'] = {
        mod = 'Minecraft',
        name = 'Deepslate Diamond Ore',
        url = 'https://mine' .. 'craft.wiki/w/Deepslate_Diamond_Ore',
        image = 'Deepslate Diamond Ore.png'
    },
    ['minecraft:deepslate_emerald_ore'] = {
        mod = 'Minecraft',
        name = 'Deepslate Emerald Ore',
        url = 'https://mine' .. 'craft.wiki/w/Deepslate_Emerald_Ore',
        image = 'Deepslate Emerald Ore.png'
    },
    ['minecraft:deepslate_gold_ore'] = {
        mod = 'Minecraft',
        name = 'Deepslate Gold Ore',
        url = 'https://mine' .. 'craft.wiki/w/Deepslate_Gold_Ore',
        image = 'Deepslate Gold Ore.png'
    },
    ['minecraft:deepslate_iron_ore'] = {
        mod = 'Minecraft',
        name = 'Deepslate Iron Ore',
        url = 'https://mine' .. 'craft.wiki/w/Deepslate_Iron_Ore',
        image = 'Deepslate Iron Ore.png'
    },
    ['minecraft:deepslate_lapis_ore'] = {
        mod = 'Minecraft',
        name = 'Deepslate Lapis Lazuli Ore',
        url = 'https://mine' .. 'craft.wiki/w/Deepslate_Lapis_Lazuli_Ore',
        image = 'Deepslate Lapis Lazuli Ore.png'
    },
    ['minecraft:deepslate_redstone_ore'] = {
        mod = 'Minecraft',
        name = 'Deepslate Redstone Ore',
        url = 'https://mine' .. 'craft.wiki/w/Deepslate_Redstone_Ore',
        image = 'Deepslate Redstone Ore.png'
    },
    ['minecraft:deepslate_tile_slab'] = {
        mod = 'Minecraft',
        name = 'Deepslate Tile Slab',
        url = 'https://mine' .. 'craft.wiki/w/Deepslate_Tile_Slab',
        image = 'Deepslate Tile Slab.png'
    },
    ['minecraft:deepslate_tile_stairs'] = {
        mod = 'Minecraft',
        name = 'Deepslate Tile Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Deepslate_Tile_Stairs',
        image = 'Deepslate Tile Stairs.png'
    },
    ['minecraft:deepslate_tile_wall'] = {
        mod = 'Minecraft',
        name = 'Deepslate Tile Wall',
        url = 'https://mine' .. 'craft.wiki/w/Deepslate_Tile_Wall',
        image = 'Deepslate Tile Wall.png'
    },
    ['minecraft:deepslate_tiles'] = {
        mod = 'Minecraft',
        name = 'Deepslate Tiles',
        url = 'https://mine' .. 'craft.wiki/w/Deepslate_Tiles',
        image = 'Deepslate Tiles.png'
    },
    ['minecraft:detector_rail'] = {
        mod = 'Minecraft',
        name = 'Detector Rail',
        url = 'https://mine' .. 'craft.wiki/w/Detector_Rail',
        image = 'Detector Rail.png'
    },
    ['minecraft:diamond'] = {
        mod = 'Minecraft',
        name = 'Diamond',
        url = 'https://mine' .. 'craft.wiki/w/Diamond',
        image = 'Diamond.png'
    },
    ['minecraft:diamond_axe'] = {
        mod = 'Minecraft',
        name = 'Diamond Axe',
        url = 'https://mine' .. 'craft.wiki/w/Diamond_Axe',
        image = 'Diamond Axe.png'
    },
    ['minecraft:diamond_block'] = {
        mod = 'Minecraft',
        name = 'Block of Diamond',
        url = 'https://mine' .. 'craft.wiki/w/Block_of_Diamond',
        image = 'Block of Diamond.png'
    },
    ['minecraft:diamond_boots'] = {
        mod = 'Minecraft',
        name = 'Diamond Boots',
        url = 'https://mine' .. 'craft.wiki/w/Diamond_Boots',
        image = 'Diamond Boots.png'
    },
    ['minecraft:diamond_chestplate'] = {
        mod = 'Minecraft',
        name = 'Diamond Chestplate',
        url = 'https://mine' .. 'craft.wiki/w/Diamond_Chestplate',
        image = 'Diamond Chestplate.png'
    },
    ['minecraft:diamond_helmet'] = {
        mod = 'Minecraft',
        name = 'Diamond Helmet',
        url = 'https://mine' .. 'craft.wiki/w/Diamond_Helmet',
        image = 'Diamond Helmet.png'
    },
    ['minecraft:diamond_hoe'] = {
        mod = 'Minecraft',
        name = 'Diamond Hoe',
        url = 'https://mine' .. 'craft.wiki/w/Diamond_Hoe',
        image = 'Diamond Hoe.png'
    },
    ['minecraft:diamond_horse_armor'] = {
        mod = 'Minecraft',
        name = 'Diamond Horse Armor',
        url = 'https://mine' .. 'craft.wiki/w/Diamond_Horse_Armor',
        image = 'Diamond Horse Armor.png'
    },
    ['minecraft:diamond_leggings'] = {
        mod = 'Minecraft',
        name = 'Diamond Leggings',
        url = 'https://mine' .. 'craft.wiki/w/Diamond_Leggings',
        image = 'Diamond Leggings.png'
    },
    ['minecraft:diamond_ore'] = {
        mod = 'Minecraft',
        name = 'Diamond Ore',
        url = 'https://mine' .. 'craft.wiki/w/Diamond_Ore',
        image = 'Diamond Ore.png'
    },
    ['minecraft:diamond_pickaxe'] = {
        mod = 'Minecraft',
        name = 'Diamond Pickaxe',
        url = 'https://mine' .. 'craft.wiki/w/Diamond_Pickaxe',
        image = 'Diamond Pickaxe.png'
    },
    ['minecraft:diamond_shovel'] = {
        mod = 'Minecraft',
        name = 'Diamond Shovel',
        url = 'https://mine' .. 'craft.wiki/w/Diamond_Shovel',
        image = 'Diamond Shovel.png'
    },
    ['minecraft:diamond_sword'] = {
        mod = 'Minecraft',
        name = 'Diamond Sword',
        url = 'https://mine' .. 'craft.wiki/w/Diamond_Sword',
        image = 'Diamond Sword.png'
    },
    ['minecraft:diorite'] = {
        mod = 'Minecraft',
        name = 'Diorite',
        url = 'https://mine' .. 'craft.wiki/w/Diorite',
        image = 'Diorite.png'
    },
    ['minecraft:diorite_slab'] = {
        mod = 'Minecraft',
        name = 'Diorite Slab',
        url = 'https://mine' .. 'craft.wiki/w/Diorite_Slab',
        image = 'Diorite Slab.png'
    },
    ['minecraft:diorite_stairs'] = {
        mod = 'Minecraft',
        name = 'Diorite Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Diorite_Stairs',
        image = 'Diorite Stairs.png'
    },
    ['minecraft:diorite_wall'] = {
        mod = 'Minecraft',
        name = 'Diorite Wall',
        url = 'https://mine' .. 'craft.wiki/w/Diorite_Wall',
        image = 'Diorite Wall.png'
    },
    ['minecraft:dirt'] = {
        mod = 'Minecraft',
        name = 'Dirt',
        url = 'https://mine' .. 'craft.wiki/w/Dirt',
        image = 'Dirt.png'
    },
    ['minecraft:dirt_path'] = {
        mod = 'Minecraft',
        name = 'Dirt Path',
        url = 'https://mine' .. 'craft.wiki/w/Dirt_Path',
        image = 'Dirt Path.png'
    },
    ['minecraft:dispenser'] = {
        mod = 'Minecraft',
        name = 'Dispenser',
        url = 'https://mine' .. 'craft.wiki/w/Dispenser',
        image = 'Dispenser.png'
    },
    ['minecraft:dolphin_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Dolphin Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Dolphin_Spawn_Egg',
        image = 'Dolphin Spawn Egg.png'
    },
    ['minecraft:donkey_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Donkey Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Donkey_Spawn_Egg',
        image = 'Donkey Spawn Egg.png'
    },
    ['minecraft:dragon_breath'] = {
        mod = 'Minecraft',
        name = 'Dragon\'s Breath',
        url = 'https://mine' .. 'craft.wiki/w/Dragon\'s_Breath',
        image = 'Dragon\'s Breath.png'
    },
    ['minecraft:dragon_egg'] = {
        mod = 'Minecraft',
        name = 'Dragon Egg',
        url = 'https://mine' .. 'craft.wiki/w/Dragon_Egg',
        image = 'Dragon Egg.png'
    },
    ['minecraft:dragon_head'] = {
        mod = 'Minecraft',
        name = 'Dragon Head',
        url = 'https://mine' .. 'craft.wiki/w/Dragon_Head',
        image = 'Dragon Head.png'
    },
    ['minecraft:dried_kelp'] = {
        mod = 'Minecraft',
        name = 'Dried Kelp',
        food = {
            hunger = 1,
            saturation = 0.6
        },
        url = 'https://mine' .. 'craft.wiki/w/Dried_Kelp',
        image = 'Dried Kelp.png'
    },
    ['minecraft:dried_kelp_block'] = {
        mod = 'Minecraft',
        name = 'Dried Kelp Block',
        url = 'https://mine' .. 'craft.wiki/w/Dried_Kelp_Block',
        image = 'Dried Kelp Block.png'
    },
    ['minecraft:dripstone_block'] = {
        mod = 'Minecraft',
        name = 'Dripstone Block',
        url = 'https://mine' .. 'craft.wiki/w/Dripstone_Block',
        image = 'Dripstone Block.png'
    },
    ['minecraft:dropper'] = {
        mod = 'Minecraft',
        name = 'Dropper',
        url = 'https://mine' .. 'craft.wiki/w/Dropper',
        image = 'Dropper.png'
    },
    ['minecraft:drowned_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Drowned Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Drowned_Spawn_Egg',
        image = 'Drowned Spawn Egg.png'
    },
    ['minecraft:egg'] = {
        mod = 'Minecraft',
        name = 'Egg',
        url = 'https://mine' .. 'craft.wiki/w/Egg',
        image = 'Egg.png'
    },
    ['minecraft:elder_guardian_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Elder Guardian Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Elder_Guardian_Spawn_Egg',
        image = 'Elder Guardian Spawn Egg.png'
    },
    ['minecraft:elytra'] = {
        mod = 'Minecraft',
        name = 'Elytra',
        url = 'https://mine' .. 'craft.wiki/w/Elytra',
        image = 'Elytra.png'
    },
    ['minecraft:emerald'] = {
        mod = 'Minecraft',
        name = 'Emerald',
        url = 'https://mine' .. 'craft.wiki/w/Emerald',
        image = 'Emerald.png'
    },
    ['minecraft:emerald_block'] = {
        mod = 'Minecraft',
        name = 'Block of Emerald',
        url = 'https://mine' .. 'craft.wiki/w/Block_of_Emerald',
        image = 'Block of Emerald.png'
    },
    ['minecraft:emerald_ore'] = {
        mod = 'Minecraft',
        name = 'Emerald Ore',
        url = 'https://mine' .. 'craft.wiki/w/Emerald_Ore',
        image = 'Emerald Ore.png'
    },
    ['minecraft:enchanted_book'] = {
        mod = 'Minecraft',
        name = 'Enchanted Book',
        url = 'https://mine' .. 'craft.wiki/w/Enchanted_Book',
        image = 'Enchanted Book.png'
    },
    ['minecraft:enchanted_golden_apple'] = {
        mod = 'Minecraft',
        name = 'Enchanted Golden Apple',
        food = {
            hunger = 4,
            saturation = 9.6
        },
        url = 'https://mine' .. 'craft.wiki/w/Enchanted_Golden_Apple',
        image = 'Enchanted Golden Apple.png'
    },
    ['minecraft:enchanting_table'] = {
        mod = 'Minecraft',
        name = 'Enchanting Table',
        url = 'https://mine' .. 'craft.wiki/w/Enchanting_Table',
        image = 'Enchanting Table.png'
    },
    ['minecraft:end_crystal'] = {
        mod = 'Minecraft',
        name = 'End Crystal',
        url = 'https://mine' .. 'craft.wiki/w/End_Crystal',
        image = 'End Crystal.png'
    },
    ['minecraft:end_portal_frame'] = {
        mod = 'Minecraft',
        name = 'End Portal Frame',
        url = 'https://mine' .. 'craft.wiki/w/End_Portal_Frame',
        image = 'End Portal Frame.png'
    },
    ['minecraft:end_rod'] = {
        mod = 'Minecraft',
        name = 'End Rod',
        url = 'https://mine' .. 'craft.wiki/w/End_Rod',
        image = 'End Rod.png'
    },
    ['minecraft:end_stone'] = {
        mod = 'Minecraft',
        name = 'End Stone',
        url = 'https://mine' .. 'craft.wiki/w/End_Stone',
        image = 'End Stone.png'
    },
    ['minecraft:end_stone_brick_slab'] = {
        mod = 'Minecraft',
        name = 'End Stone Brick Slab',
        url = 'https://mine' .. 'craft.wiki/w/End_Stone_Brick_Slab',
        image = 'End Stone Brick Slab.png'
    },
    ['minecraft:end_stone_brick_stairs'] = {
        mod = 'Minecraft',
        name = 'End Stone Brick Stairs',
        url = 'https://mine' .. 'craft.wiki/w/End_Stone_Brick_Stairs',
        image = 'End Stone Brick Stairs.png'
    },
    ['minecraft:end_stone_brick_wall'] = {
        mod = 'Minecraft',
        name = 'End Stone Brick Wall',
        url = 'https://mine' .. 'craft.wiki/w/End_Stone_Brick_Wall',
        image = 'End Stone Brick Wall.png'
    },
    ['minecraft:end_stone_bricks'] = {
        mod = 'Minecraft',
        name = 'End Stone Bricks',
        url = 'https://mine' .. 'craft.wiki/w/End_Stone_Bricks',
        image = 'End Stone Bricks.png'
    },
    ['minecraft:ender_chest'] = {
        mod = 'Minecraft',
        name = 'Ender Chest',
        url = 'https://mine' .. 'craft.wiki/w/Ender_Chest',
        image = 'Ender Chest.png'
    },
    ['minecraft:ender_eye'] = {
        mod = 'Minecraft',
        name = 'Eye of Ender',
        url = 'https://mine' .. 'craft.wiki/w/Eye_of_Ender',
        image = 'Eye of Ender.png'
    },
    ['minecraft:ender_pearl'] = {
        mod = 'Minecraft',
        name = 'Ender Pearl',
        url = 'https://mine' .. 'craft.wiki/w/Ender_Pearl',
        image = 'Ender Pearl.png'
    },
    ['minecraft:enderman_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Enderman Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Enderman_Spawn_Egg',
        image = 'Enderman Spawn Egg.png'
    },
    ['minecraft:endermite_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Endermite Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Endermite_Spawn_Egg',
        image = 'Endermite Spawn Egg.png'
    },
    ['minecraft:evoker_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Evoker Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Evoker_Spawn_Egg',
        image = 'Evoker Spawn Egg.png'
    },
    ['minecraft:experience_bottle'] = {
        mod = 'Minecraft',
        name = 'Bottle o\' Enchanting',
        url = 'https://mine' .. 'craft.wiki/w/Bottle_o\'_Enchanting',
        image = 'Bottle o\' Enchanting.png'
    },
    ['minecraft:exposed_copper'] = {
        mod = 'Minecraft',
        name = 'Exposed Copper',
        url = 'https://mine' .. 'craft.wiki/w/Exposed_Copper',
        image = 'Exposed Copper.png'
    },
    ['minecraft:exposed_cut_copper'] = {
        mod = 'Minecraft',
        name = 'Exposed Cut Copper',
        url = 'https://mine' .. 'craft.wiki/w/Exposed_Cut_Copper',
        image = 'Exposed Cut Copper.png'
    },
    ['minecraft:exposed_cut_copper_slab'] = {
        mod = 'Minecraft',
        name = 'Exposed Cut Copper Slab',
        url = 'https://mine' .. 'craft.wiki/w/Exposed_Cut_Copper_Slab',
        image = 'Exposed Cut Copper Slab.png'
    },
    ['minecraft:exposed_cut_copper_stairs'] = {
        mod = 'Minecraft',
        name = 'Exposed Cut Copper Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Exposed_Cut_Copper_Stairs',
        image = 'Exposed Cut Copper Stairs.png'
    },
    ['minecraft:farmland'] = {
        mod = 'Minecraft',
        name = 'Farmland',
        url = 'https://mine' .. 'craft.wiki/w/Farmland',
        image = 'Farmland.png'
    },
    ['minecraft:feather'] = {
        mod = 'Minecraft',
        name = 'Feather',
        url = 'https://mine' .. 'craft.wiki/w/Feather',
        image = 'Feather.png'
    },
    ['minecraft:fermented_spider_eye'] = {
        mod = 'Minecraft',
        name = 'Fermented Spider Eye',
        url = 'https://mine' .. 'craft.wiki/w/Fermented_Spider_Eye',
        image = 'Fermented Spider Eye.png'
    },
    ['minecraft:fern'] = {
        mod = 'Minecraft',
        name = 'Fern',
        url = 'https://mine' .. 'craft.wiki/w/Fern',
        image = 'Fern.png'
    },
    ['minecraft:filled_map'] = {
        mod = 'Minecraft',
        name = 'Map',
        url = 'https://mine' .. 'craft.wiki/w/Map',
        image = 'Map.png'
    },
    ['minecraft:fire_charge'] = {
        mod = 'Minecraft',
        name = 'Fire Charge',
        url = 'https://mine' .. 'craft.wiki/w/Fire_Charge',
        image = 'Fire Charge.png'
    },
    ['minecraft:fire_coral'] = {
        mod = 'Minecraft',
        name = 'Fire Coral',
        url = 'https://mine' .. 'craft.wiki/w/Fire_Coral',
        image = 'Fire Coral.png'
    },
    ['minecraft:fire_coral_block'] = {
        mod = 'Minecraft',
        name = 'Fire Coral Block',
        url = 'https://mine' .. 'craft.wiki/w/Fire_Coral_Block',
        image = 'Fire Coral Block.png'
    },
    ['minecraft:fire_coral_fan'] = {
        mod = 'Minecraft',
        name = 'Fire Coral Fan',
        url = 'https://mine' .. 'craft.wiki/w/Fire_Coral_Fan',
        image = 'Fire Coral Fan.png'
    },
    ['minecraft:firework_rocket'] = {
        mod = 'Minecraft',
        name = 'Firework Rocket',
        url = 'https://mine' .. 'craft.wiki/w/Firework_Rocket',
        image = 'Firework Rocket.png'
    },
    ['minecraft:firework_star'] = {
        mod = 'Minecraft',
        name = 'Firework Star',
        url = 'https://mine' .. 'craft.wiki/w/Firework_Star',
        image = 'Firework Star.png'
    },
    ['minecraft:fishing_rod'] = {
        mod = 'Minecraft',
        name = 'Fishing Rod',
        url = 'https://mine' .. 'craft.wiki/w/Fishing_Rod',
        image = 'Fishing Rod.png'
    },
    ['minecraft:fletching_table'] = {
        mod = 'Minecraft',
        name = 'Fletching Table',
        url = 'https://mine' .. 'craft.wiki/w/Fletching_Table',
        image = 'Fletching Table.png'
    },
    ['minecraft:flint'] = {
        mod = 'Minecraft',
        name = 'Flint',
        url = 'https://mine' .. 'craft.wiki/w/Flint',
        image = 'Flint.png'
    },
    ['minecraft:flint_and_steel'] = {
        mod = 'Minecraft',
        name = 'Flint and Steel',
        url = 'https://mine' .. 'craft.wiki/w/Flint_and_Steel',
        image = 'Flint and Steel.png',
        shiftt = 'The Nether is Disabled. Nether content is distributed across planets. Follow the questbook for more information.'
    },
    ['minecraft:flower_banner_pattern'] = {
        mod = 'Minecraft',
        name = 'Flower Charge Banner Pattern',
        url = 'https://mine' .. 'craft.wiki/w/Flower_Charge_Banner_Pattern',
        image = 'Flower Charge Banner Pattern.png'
    },
    ['minecraft:flower_pot'] = {
        mod = 'Minecraft',
        name = 'Flower Pot',
        url = 'https://mine' .. 'craft.wiki/w/Flower_Pot',
        image = 'Flower Pot.png'
    },
    ['minecraft:flowering_azalea'] = {
        mod = 'Minecraft',
        name = 'Flowering Azalea',
        url = 'https://mine' .. 'craft.wiki/w/Flowering_Azalea',
        image = 'Flowering Azalea.png'
    },
    ['minecraft:flowering_azalea_leaves'] = {
        mod = 'Minecraft',
        name = 'Flowering Azalea Leaves',
        url = 'https://mine' .. 'craft.wiki/w/Flowering_Azalea_Leaves',
        image = 'Flowering Azalea Leaves.png'
    },
    ['minecraft:fox_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Fox Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Fox_Spawn_Egg',
        image = 'Fox Spawn Egg.png'
    },
    ['minecraft:furnace'] = {
        mod = 'Minecraft',
        name = 'Furnace',
        url = 'https://mine' .. 'craft.wiki/w/Furnace',
        image = 'Furnace.png'
    },
    ['minecraft:furnace_minecart'] = {
        mod = 'Minecraft',
        name = 'Minecart with Furnace',
        url = 'https://mine' .. 'craft.wiki/w/Minecart_with_Furnace',
        image = 'Minecart with Furnace.png'
    },
    ['minecraft:ghast_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Ghast Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Ghast_Spawn_Egg',
        image = 'Ghast Spawn Egg.png'
    },
    ['minecraft:ghast_tear'] = {
        mod = 'Minecraft',
        name = 'Ghast Tear',
        url = 'https://mine' .. 'craft.wiki/w/Ghast_Tear',
        image = 'Ghast Tear.png'
    },
    ['minecraft:gilded_blackstone'] = {
        mod = 'Minecraft',
        name = 'Gilded Blackstone',
        url = 'https://mine' .. 'craft.wiki/w/Gilded_Blackstone',
        image = 'Gilded Blackstone.png'
    },
    ['minecraft:glass'] = {
        mod = 'Minecraft',
        name = 'Glass',
        url = 'https://mine' .. 'craft.wiki/w/Glass',
        image = 'Glass.png'
    },
    ['minecraft:glass_bottle'] = {
        mod = 'Minecraft',
        name = 'Glass Bottle',
        url = 'https://mine' .. 'craft.wiki/w/Glass_Bottle',
        image = 'Glass Bottle.png'
    },
    ['minecraft:glass_pane'] = {
        mod = 'Minecraft',
        name = 'Glass Pane',
        url = 'https://mine' .. 'craft.wiki/w/Glass_Pane',
        image = 'Glass Pane.png'
    },
    ['minecraft:glistering_melon_slice'] = {
        mod = 'Minecraft',
        name = 'Glistering Melon Slice',
        url = 'https://mine' .. 'craft.wiki/w/Glistering_Melon_Slice',
        image = 'Glistering Melon Slice.png'
    },
    ['minecraft:globe_banner_pattern'] = {
        mod = 'Minecraft',
        name = 'Globe Banner Pattern',
        url = 'https://mine' .. 'craft.wiki/w/Globe_Banner_Pattern',
        image = 'Globe Banner Pattern.png'
    },
    ['minecraft:glow_berries'] = {
        mod = 'Minecraft',
        name = 'Glow Berries',
        food = {
            hunger = 2,
            saturation = 0.4
        },
        url = 'https://mine' .. 'craft.wiki/w/Glow_Berries',
        image = 'Glow Berries.png'
    },
    ['minecraft:glow_ink_sac'] = {
        mod = 'Minecraft',
        name = 'Glow Ink Sac',
        url = 'https://mine' .. 'craft.wiki/w/Glow_Ink_Sac',
        image = 'Glow Ink Sac.png'
    },
    ['minecraft:glow_item_frame'] = {
        mod = 'Minecraft',
        name = 'Glow Item Frame',
        url = 'https://mine' .. 'craft.wiki/w/Glow_Item_Frame',
        image = 'Glow Item Frame.png'
    },
    ['minecraft:glow_lichen'] = {
        mod = 'Minecraft',
        name = 'Glow Lichen',
        url = 'https://mine' .. 'craft.wiki/w/Glow_Lichen',
        image = 'Glow Lichen.png'
    },
    ['minecraft:glow_squid_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Glow Squid Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Glow_Squid_Spawn_Egg',
        image = 'Glow Squid Spawn Egg.png'
    },
    ['minecraft:glowstone'] = {
        mod = 'Minecraft',
        name = 'Glowstone',
        url = 'https://mine' .. 'craft.wiki/w/Glowstone',
        image = 'Glowstone.png'
    },
    ['minecraft:glowstone_dust'] = {
        mod = 'Minecraft',
        name = 'Glowstone Dust',
        url = 'https://mine' .. 'craft.wiki/w/Glowstone_Dust',
        image = 'Glowstone Dust.png'
    },
    ['minecraft:goat_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Goat Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Goat_Spawn_Egg',
        image = 'Goat Spawn Egg.png'
    },
    ['minecraft:gold_block'] = {
        mod = 'Minecraft',
        name = 'Block of Gold',
        url = 'https://mine' .. 'craft.wiki/w/Block_of_Gold',
        image = 'Block of Gold.png'
    },
    ['minecraft:gold_ingot'] = {
        mod = 'Minecraft',
        name = 'Gold Ingot',
        url = 'https://mine' .. 'craft.wiki/w/Gold_Ingot',
        image = 'Gold Ingot.png'
    },
    ['minecraft:gold_nugget'] = {
        mod = 'Minecraft',
        name = 'Gold Nugget',
        url = 'https://mine' .. 'craft.wiki/w/Gold_Nugget',
        image = 'Gold Nugget.png'
    },
    ['minecraft:gold_ore'] = {
        mod = 'Minecraft',
        name = 'Gold Ore',
        url = 'https://mine' .. 'craft.wiki/w/Gold_Ore',
        image = 'Gold Ore.png'
    },
    ['minecraft:golden_apple'] = {
        mod = 'Minecraft',
        name = 'Golden Apple',
        food = {
            hunger = 4,
            saturation = 9.6
        },
        url = 'https://mine' .. 'craft.wiki/w/Golden_Apple',
        image = 'Golden Apple.png'
    },
    ['minecraft:golden_axe'] = {
        mod = 'Minecraft',
        name = 'Golden Axe',
        url = 'https://mine' .. 'craft.wiki/w/Golden_Axe',
        image = 'Golden Axe.png'
    },
    ['minecraft:golden_boots'] = {
        mod = 'Minecraft',
        name = 'Golden Boots',
        url = 'https://mine' .. 'craft.wiki/w/Golden_Boots',
        image = 'Golden Boots.png'
    },
    ['minecraft:golden_carrot'] = {
        mod = 'Minecraft',
        name = 'Golden Carrot',
        food = {
            hunger = 6,
            saturation = 14.4
        },
        url = 'https://mine' .. 'craft.wiki/w/Golden_Carrot',
        image = 'Golden Carrot.png'
    },
    ['minecraft:golden_chestplate'] = {
        mod = 'Minecraft',
        name = 'Golden Chestplate',
        url = 'https://mine' .. 'craft.wiki/w/Golden_Chestplate',
        image = 'Golden Chestplate.png'
    },
    ['minecraft:golden_helmet'] = {
        mod = 'Minecraft',
        name = 'Golden Helmet',
        url = 'https://mine' .. 'craft.wiki/w/Golden_Helmet',
        image = 'Golden Helmet.png'
    },
    ['minecraft:golden_hoe'] = {
        mod = 'Minecraft',
        name = 'Golden Hoe',
        url = 'https://mine' .. 'craft.wiki/w/Golden_Hoe',
        image = 'Golden Hoe.png'
    },
    ['minecraft:golden_horse_armor'] = {
        mod = 'Minecraft',
        name = 'Golden Horse Armor',
        url = 'https://mine' .. 'craft.wiki/w/Golden_Horse_Armor',
        image = 'Golden Horse Armor.png'
    },
    ['minecraft:golden_leggings'] = {
        mod = 'Minecraft',
        name = 'Golden Leggings',
        url = 'https://mine' .. 'craft.wiki/w/Golden_Leggings',
        image = 'Golden Leggings.png'
    },
    ['minecraft:golden_pickaxe'] = {
        mod = 'Minecraft',
        name = 'Golden Pickaxe',
        url = 'https://mine' .. 'craft.wiki/w/Golden_Pickaxe',
        image = 'Golden Pickaxe.png'
    },
    ['minecraft:golden_shovel'] = {
        mod = 'Minecraft',
        name = 'Golden Shovel',
        url = 'https://mine' .. 'craft.wiki/w/Golden_Shovel',
        image = 'Golden Shovel.png'
    },
    ['minecraft:golden_sword'] = {
        mod = 'Minecraft',
        name = 'Golden Sword',
        url = 'https://mine' .. 'craft.wiki/w/Golden_Sword',
        image = 'Golden Sword.png'
    },
    ['minecraft:granite'] = {
        mod = 'Minecraft',
        name = 'Granite',
        url = 'https://mine' .. 'craft.wiki/w/Granite',
        image = 'Granite.png'
    },
    ['minecraft:granite_slab'] = {
        mod = 'Minecraft',
        name = 'Granite Slab',
        url = 'https://mine' .. 'craft.wiki/w/Granite_Slab',
        image = 'Granite Slab.png'
    },
    ['minecraft:granite_stairs'] = {
        mod = 'Minecraft',
        name = 'Granite Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Granite_Stairs',
        image = 'Granite Stairs.png'
    },
    ['minecraft:granite_wall'] = {
        mod = 'Minecraft',
        name = 'Granite Wall',
        url = 'https://mine' .. 'craft.wiki/w/Granite_Wall',
        image = 'Granite Wall.png'
    },
    ['minecraft:grass'] = {
        mod = 'Minecraft',
        name = 'Grass',
        url = 'https://mine' .. 'craft.wiki/w/Grass',
        image = 'Grass.png'
    },
    ['minecraft:grass_block'] = {
        mod = 'Minecraft',
        name = 'Grass Block',
        url = 'https://mine' .. 'craft.wiki/w/Grass_Block',
        image = 'Grass Block.png'
    },
    ['minecraft:gravel'] = {
        mod = 'Minecraft',
        name = 'Gravel',
        url = 'https://mine' .. 'craft.wiki/w/Gravel',
        image = 'Gravel.png'
    },
    ['minecraft:gray_banner'] = {
        mod = 'Minecraft',
        name = 'Gray Banner',
        url = 'https://mine' .. 'craft.wiki/w/Gray_Banner',
        image = 'Gray Banner.png'
    },
    ['minecraft:gray_bed'] = {
        mod = 'Minecraft',
        name = 'Gray Bed',
        url = 'https://mine' .. 'craft.wiki/w/Gray_Bed',
        image = 'Gray Bed.png'
    },
    ['minecraft:gray_candle'] = {
        mod = 'Minecraft',
        name = 'Gray Candle',
        url = 'https://mine' .. 'craft.wiki/w/Gray_Candle',
        image = 'Gray Candle.png'
    },
    ['minecraft:gray_carpet'] = {
        mod = 'Minecraft',
        name = 'Gray Carpet',
        url = 'https://mine' .. 'craft.wiki/w/Gray_Carpet',
        image = 'Gray Carpet.png'
    },
    ['minecraft:gray_concrete'] = {
        mod = 'Minecraft',
        name = 'Gray Concrete',
        url = 'https://mine' .. 'craft.wiki/w/Gray_Concrete',
        image = 'Gray Concrete.png'
    },
    ['minecraft:gray_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'Gray Concrete Powder',
        url = 'https://mine' .. 'craft.wiki/w/Gray_Concrete_Powder',
        image = 'Gray Concrete Powder.png'
    },
    ['minecraft:gray_dye'] = {
        mod = 'Minecraft',
        name = 'Gray Dye',
        url = 'https://mine' .. 'craft.wiki/w/Gray_Dye',
        image = 'Gray Dye.png'
    },
    ['minecraft:gray_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'Gray Glazed Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Gray_Glazed_Terracotta',
        image = 'Gray Glazed Terracotta.png'
    },
    ['minecraft:gray_shulker_box'] = {
        mod = 'Minecraft',
        name = 'Gray Shulker Box',
        url = 'https://mine' .. 'craft.wiki/w/Gray_Shulker_Box',
        image = 'Gray Shulker Box.png'
    },
    ['minecraft:gray_stained_glass'] = {
        mod = 'Minecraft',
        name = 'Gray Stained Glass',
        url = 'https://mine' .. 'craft.wiki/w/Gray_Stained_Glass',
        image = 'Gray Stained Glass.png'
    },
    ['minecraft:gray_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'Gray Stained Glass Pane',
        url = 'https://mine' .. 'craft.wiki/w/Gray_Stained_Glass_Pane',
        image = 'Gray Stained Glass Pane.png'
    },
    ['minecraft:gray_terracotta'] = {
        mod = 'Minecraft',
        name = 'Gray Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Gray_Terracotta',
        image = 'Gray Terracotta.png'
    },
    ['minecraft:gray_wool'] = {
        mod = 'Minecraft',
        name = 'Gray Wool',
        url = 'https://mine' .. 'craft.wiki/w/Gray_Wool',
        image = 'Gray Wool.png'
    },
    ['minecraft:green_banner'] = {
        mod = 'Minecraft',
        name = 'Green Banner',
        url = 'https://mine' .. 'craft.wiki/w/Green_Banner',
        image = 'Green Banner.png'
    },
    ['minecraft:green_bed'] = {
        mod = 'Minecraft',
        name = 'Green Bed',
        url = 'https://mine' .. 'craft.wiki/w/Green_Bed',
        image = 'Green Bed.png'
    },
    ['minecraft:green_candle'] = {
        mod = 'Minecraft',
        name = 'Green Candle',
        url = 'https://mine' .. 'craft.wiki/w/Green_Candle',
        image = 'Green Candle.png'
    },
    ['minecraft:green_carpet'] = {
        mod = 'Minecraft',
        name = 'Green Carpet',
        url = 'https://mine' .. 'craft.wiki/w/Green_Carpet',
        image = 'Green Carpet.png'
    },
    ['minecraft:green_concrete'] = {
        mod = 'Minecraft',
        name = 'Green Concrete',
        url = 'https://mine' .. 'craft.wiki/w/Green_Concrete',
        image = 'Green Concrete.png'
    },
    ['minecraft:green_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'Green Concrete Powder',
        url = 'https://mine' .. 'craft.wiki/w/Green_Concrete_Powder',
        image = 'Green Concrete Powder.png'
    },
    ['minecraft:green_dye'] = {
        mod = 'Minecraft',
        name = 'Green Dye',
        url = 'https://mine' .. 'craft.wiki/w/Green_Dye',
        image = 'Green Dye.png'
    },
    ['minecraft:green_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'Green Glazed Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Green_Glazed_Terracotta',
        image = 'Green Glazed Terracotta.png'
    },
    ['minecraft:green_shulker_box'] = {
        mod = 'Minecraft',
        name = 'Green Shulker Box',
        url = 'https://mine' .. 'craft.wiki/w/Green_Shulker_Box',
        image = 'Green Shulker Box.png'
    },
    ['minecraft:green_stained_glass'] = {
        mod = 'Minecraft',
        name = 'Green Stained Glass',
        url = 'https://mine' .. 'craft.wiki/w/Green_Stained_Glass',
        image = 'Green Stained Glass.png'
    },
    ['minecraft:green_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'Green Stained Glass Pane',
        url = 'https://mine' .. 'craft.wiki/w/Green_Stained_Glass_Pane',
        image = 'Green Stained Glass Pane.png'
    },
    ['minecraft:green_terracotta'] = {
        mod = 'Minecraft',
        name = 'Green Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Green_Terracotta',
        image = 'Green Terracotta.png'
    },
    ['minecraft:green_wool'] = {
        mod = 'Minecraft',
        name = 'Green Wool',
        url = 'https://mine' .. 'craft.wiki/w/Green_Wool',
        image = 'Green Wool.png'
    },
    ['minecraft:grindstone'] = {
        mod = 'Minecraft',
        name = 'Grindstone',
        url = 'https://mine' .. 'craft.wiki/w/Grindstone',
        image = 'Grindstone.png'
    },
    ['minecraft:guardian_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Guardian Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Guardian_Spawn_Egg',
        image = 'Guardian Spawn Egg.png'
    },
    ['minecraft:gunpowder'] = {
        mod = 'Minecraft',
        name = 'Gunpowder',
        url = 'https://mine' .. 'craft.wiki/w/Gunpowder',
        image = 'Gunpowder.png'
    },
    ['minecraft:hanging_roots'] = {
        mod = 'Minecraft',
        name = 'Hanging Roots',
        url = 'https://mine' .. 'craft.wiki/w/Hanging_Roots',
        image = 'Hanging Roots.png'
    },
    ['minecraft:hay_block'] = {
        mod = 'Minecraft',
        name = 'Hay Bale',
        url = 'https://mine' .. 'craft.wiki/w/Hay_Bale',
        image = 'Hay Bale.png'
    },
    ['minecraft:heart_of_the_sea'] = {
        mod = 'Minecraft',
        name = 'Heart of the Sea',
        url = 'https://mine' .. 'craft.wiki/w/Heart_of_the_Sea',
        image = 'Heart of the Sea.png'
    },
    ['minecraft:heavy_weighted_pressure_plate'] = {
        mod = 'Minecraft',
        name = 'Heavy Weighted Pressure Plate',
        url = 'https://mine' .. 'craft.wiki/w/Heavy_Weighted_Pressure_Plate',
        image = 'Heavy Weighted Pressure Plate.png'
    },
    ['minecraft:hoglin_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Hoglin Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Hoglin_Spawn_Egg',
        image = 'Hoglin Spawn Egg.png'
    },
    ['minecraft:honey_block'] = {
        mod = 'Minecraft',
        name = 'Honey Block',
        url = 'https://mine' .. 'craft.wiki/w/Honey_Block',
        image = 'Honey Block.png'
    },
    ['minecraft:honey_bottle'] = {
        mod = 'Minecraft',
        name = 'Honey Bottle',
        food = {
            hunger = 6,
            saturation = 1.2
        },
        url = 'https://mine' .. 'craft.wiki/w/Honey_Bottle',
        image = 'Honey Bottle.png'
    },
    ['minecraft:honeycomb'] = {
        mod = 'Minecraft',
        name = 'Honeycomb',
        url = 'https://mine' .. 'craft.wiki/w/Honeycomb',
        image = 'Honeycomb.png'
    },
    ['minecraft:honeycomb_block'] = {
        mod = 'Minecraft',
        name = 'Honeycomb Block',
        url = 'https://mine' .. 'craft.wiki/w/Honeycomb_Block',
        image = 'Honeycomb Block.png'
    },
    ['minecraft:hopper'] = {
        mod = 'Minecraft',
        name = 'Hopper',
        url = 'https://mine' .. 'craft.wiki/w/Hopper',
        image = 'Hopper.png'
    },
    ['minecraft:hopper_minecart'] = {
        mod = 'Minecraft',
        name = 'Minecart with Hopper',
        url = 'https://mine' .. 'craft.wiki/w/Minecart_with_Hopper',
        image = 'Minecart with Hopper.png'
    },
    ['minecraft:horn_coral'] = {
        mod = 'Minecraft',
        name = 'Horn Coral',
        url = 'https://mine' .. 'craft.wiki/w/Horn_Coral',
        image = 'Horn Coral.png'
    },
    ['minecraft:horn_coral_block'] = {
        mod = 'Minecraft',
        name = 'Horn Coral Block',
        url = 'https://mine' .. 'craft.wiki/w/Horn_Coral_Block',
        image = 'Horn Coral Block.png'
    },
    ['minecraft:horn_coral_fan'] = {
        mod = 'Minecraft',
        name = 'Horn Coral Fan',
        url = 'https://mine' .. 'craft.wiki/w/Horn_Coral_Fan',
        image = 'Horn Coral Fan.png'
    },
    ['minecraft:horse_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Horse Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Horse_Spawn_Egg',
        image = 'Horse Spawn Egg.png'
    },
    ['minecraft:husk_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Husk Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Husk_Spawn_Egg',
        image = 'Husk Spawn Egg.png'
    },
    ['minecraft:ice'] = {
        mod = 'Minecraft',
        name = 'Ice',
        url = 'https://mine' .. 'craft.wiki/w/Ice',
        image = 'Ice.png'
    },
    ['minecraft:infested_chiseled_stone_bricks'] = {
        mod = 'Minecraft',
        name = 'Infested Chiseled Stone Bricks',
        url = 'https://mine' .. 'craft.wiki/w/Infested_Chiseled_Stone_Bricks',
        image = 'Infested Chiseled Stone Bricks.png'
    },
    ['minecraft:infested_cobblestone'] = {
        mod = 'Minecraft',
        name = 'Infested Cobblestone',
        url = 'https://mine' .. 'craft.wiki/w/Infested_Cobblestone',
        image = 'Infested Cobblestone.png'
    },
    ['minecraft:infested_cracked_stone_bricks'] = {
        mod = 'Minecraft',
        name = 'Infested Cracked Stone Bricks',
        url = 'https://mine' .. 'craft.wiki/w/Infested_Cracked_Stone_Bricks',
        image = 'Infested Cracked Stone Bricks.png'
    },
    ['minecraft:infested_deepslate'] = {
        mod = 'Minecraft',
        name = 'Infested Deepslate',
        url = 'https://mine' .. 'craft.wiki/w/Infested_Deepslate',
        image = 'Infested Deepslate.png'
    },
    ['minecraft:infested_mossy_stone_bricks'] = {
        mod = 'Minecraft',
        name = 'Infested Mossy Stone Bricks',
        url = 'https://mine' .. 'craft.wiki/w/Infested_Mossy_Stone_Bricks',
        image = 'Infested Mossy Stone Bricks.png'
    },
    ['minecraft:infested_stone'] = {
        mod = 'Minecraft',
        name = 'Infested Stone',
        url = 'https://mine' .. 'craft.wiki/w/Infested_Stone',
        image = 'Infested Stone.png'
    },
    ['minecraft:infested_stone_bricks'] = {
        mod = 'Minecraft',
        name = 'Infested Stone Bricks',
        url = 'https://mine' .. 'craft.wiki/w/Infested_Stone_Bricks',
        image = 'Infested Stone Bricks.png'
    },
    ['minecraft:ink_sac'] = {
        mod = 'Minecraft',
        name = 'Ink Sac',
        url = 'https://mine' .. 'craft.wiki/w/Ink_Sac',
        image = 'Ink Sac.png'
    },
    ['minecraft:iron_axe'] = {
        mod = 'Minecraft',
        name = 'Iron Axe',
        url = 'https://mine' .. 'craft.wiki/w/Iron_Axe',
        image = 'Iron Axe.png'
    },
    ['minecraft:iron_bars'] = {
        mod = 'Minecraft',
        name = 'Iron Bars',
        url = 'https://mine' .. 'craft.wiki/w/Iron_Bars',
        image = 'Iron Bars.png'
    },
    ['minecraft:iron_block'] = {
        mod = 'Minecraft',
        name = 'Block of Iron',
        url = 'https://mine' .. 'craft.wiki/w/Block_of_Iron',
        image = 'Block of Iron.png'
    },
    ['minecraft:iron_boots'] = {
        mod = 'Minecraft',
        name = 'Iron Boots',
        url = 'https://mine' .. 'craft.wiki/w/Iron_Boots',
        image = 'Iron Boots.png'
    },
    ['minecraft:iron_chestplate'] = {
        mod = 'Minecraft',
        name = 'Iron Chestplate',
        url = 'https://mine' .. 'craft.wiki/w/Iron_Chestplate',
        image = 'Iron Chestplate.png'
    },
    ['minecraft:iron_door'] = {
        mod = 'Minecraft',
        name = 'Iron Door',
        url = 'https://mine' .. 'craft.wiki/w/Iron_Door',
        image = 'Iron Door.png'
    },
    ['minecraft:iron_helmet'] = {
        mod = 'Minecraft',
        name = 'Iron Helmet',
        url = 'https://mine' .. 'craft.wiki/w/Iron_Helmet',
        image = 'Iron Helmet.png'
    },
    ['minecraft:iron_hoe'] = {
        mod = 'Minecraft',
        name = 'Iron Hoe',
        url = 'https://mine' .. 'craft.wiki/w/Iron_Hoe',
        image = 'Iron Hoe.png'
    },
    ['minecraft:iron_horse_armor'] = {
        mod = 'Minecraft',
        name = 'Iron Horse Armor',
        url = 'https://mine' .. 'craft.wiki/w/Iron_Horse_Armor',
        image = 'Iron Horse Armor.png'
    },
    ['minecraft:iron_ingot'] = {
        mod = 'Minecraft',
        name = 'Iron Ingot',
        url = 'https://mine' .. 'craft.wiki/w/Iron_Ingot',
        image = 'Iron Ingot.png'
    },
    ['minecraft:iron_leggings'] = {
        mod = 'Minecraft',
        name = 'Iron Leggings',
        url = 'https://mine' .. 'craft.wiki/w/Iron_Leggings',
        image = 'Iron Leggings.png'
    },
    ['minecraft:iron_nugget'] = {
        mod = 'Minecraft',
        name = 'Iron Nugget',
        url = 'https://mine' .. 'craft.wiki/w/Iron_Nugget',
        image = 'Iron Nugget.png'
    },
    ['minecraft:iron_ore'] = {
        mod = 'Minecraft',
        name = 'Iron Ore',
        url = 'https://mine' .. 'craft.wiki/w/Iron_Ore',
        image = 'Iron Ore.png'
    },
    ['minecraft:iron_pickaxe'] = {
        mod = 'Minecraft',
        name = 'Iron Pickaxe',
        url = 'https://mine' .. 'craft.wiki/w/Iron_Pickaxe',
        image = 'Iron Pickaxe.png'
    },
    ['minecraft:iron_shovel'] = {
        mod = 'Minecraft',
        name = 'Iron Shovel',
        url = 'https://mine' .. 'craft.wiki/w/Iron_Shovel',
        image = 'Iron Shovel.png'
    },
    ['minecraft:iron_sword'] = {
        mod = 'Minecraft',
        name = 'Iron Sword',
        url = 'https://mine' .. 'craft.wiki/w/Iron_Sword',
        image = 'Iron Sword.png'
    },
    ['minecraft:iron_trapdoor'] = {
        mod = 'Minecraft',
        name = 'Iron Trapdoor',
        url = 'https://mine' .. 'craft.wiki/w/Iron_Trapdoor',
        image = 'Iron Trapdoor.png'
    },
    ['minecraft:item_frame'] = {
        mod = 'Minecraft',
        name = 'Item Frame',
        url = 'https://mine' .. 'craft.wiki/w/Item_Frame',
        image = 'Item Frame.png'
    },
    ['minecraft:jack_o_lantern'] = {
        mod = 'Minecraft',
        name = 'Jack o\'Lantern',
        url = 'https://mine' .. 'craft.wiki/w/Jack_o\'Lantern',
        image = 'Jack o\'Lantern.png'
    },
    ['minecraft:jigsaw'] = {
        mod = 'Minecraft',
        name = 'Jigsaw Block',
        url = 'https://mine' .. 'craft.wiki/w/Jigsaw_Block',
        image = 'Jigsaw Block.png'
    },
    ['minecraft:jukebox'] = {
        mod = 'Minecraft',
        name = 'Jukebox',
        url = 'https://mine' .. 'craft.wiki/w/Jukebox',
        image = 'Jukebox.png'
    },
    ['minecraft:jungle_boat'] = {
        mod = 'Minecraft',
        name = 'Jungle Boat',
        url = 'https://mine' .. 'craft.wiki/w/Jungle_Boat',
        image = 'Jungle Boat.png'
    },
    ['minecraft:jungle_button'] = {
        mod = 'Minecraft',
        name = 'Jungle Button',
        url = 'https://mine' .. 'craft.wiki/w/Jungle_Button',
        image = 'Jungle Button.png'
    },
    ['minecraft:jungle_door'] = {
        mod = 'Minecraft',
        name = 'Jungle Door',
        url = 'https://mine' .. 'craft.wiki/w/Jungle_Door',
        image = 'Jungle Door.png'
    },
    ['minecraft:jungle_fence'] = {
        mod = 'Minecraft',
        name = 'Jungle Fence',
        url = 'https://mine' .. 'craft.wiki/w/Jungle_Fence',
        image = 'Jungle Fence.png'
    },
    ['minecraft:jungle_fence_gate'] = {
        mod = 'Minecraft',
        name = 'Jungle Fence Gate',
        url = 'https://mine' .. 'craft.wiki/w/Jungle_Fence_Gate',
        image = 'Jungle Fence Gate.png'
    },
    ['minecraft:jungle_leaves'] = {
        mod = 'Minecraft',
        name = 'Jungle Leaves',
        url = 'https://mine' .. 'craft.wiki/w/Jungle_Leaves',
        image = 'Jungle Leaves.png'
    },
    ['minecraft:jungle_log'] = {
        mod = 'Minecraft',
        name = 'Jungle Log',
        url = 'https://mine' .. 'craft.wiki/w/Jungle_Log',
        image = 'Jungle Log.png'
    },
    ['minecraft:jungle_planks'] = {
        mod = 'Minecraft',
        name = 'Jungle Planks',
        url = 'https://mine' .. 'craft.wiki/w/Jungle_Planks',
        image = 'Jungle Planks.png'
    },
    ['minecraft:jungle_pressure_plate'] = {
        mod = 'Minecraft',
        name = 'Jungle Pressure Plate',
        url = 'https://mine' .. 'craft.wiki/w/Jungle_Pressure_Plate',
        image = 'Jungle Pressure Plate.png'
    },
    ['minecraft:jungle_sapling'] = {
        mod = 'Minecraft',
        name = 'Jungle Sapling',
        url = 'https://mine' .. 'craft.wiki/w/Jungle_Sapling',
        image = 'Jungle Sapling.png'
    },
    ['minecraft:jungle_sign'] = {
        mod = 'Minecraft',
        name = 'Jungle Sign',
        url = 'https://mine' .. 'craft.wiki/w/Jungle_Sign',
        image = 'Jungle Sign.png'
    },
    ['minecraft:jungle_slab'] = {
        mod = 'Minecraft',
        name = 'Jungle Slab',
        url = 'https://mine' .. 'craft.wiki/w/Jungle_Slab',
        image = 'Jungle Slab.png'
    },
    ['minecraft:jungle_stairs'] = {
        mod = 'Minecraft',
        name = 'Jungle Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Jungle_Stairs',
        image = 'Jungle Stairs.png'
    },
    ['minecraft:jungle_trapdoor'] = {
        mod = 'Minecraft',
        name = 'Jungle Trapdoor',
        url = 'https://mine' .. 'craft.wiki/w/Jungle_Trapdoor',
        image = 'Jungle Trapdoor.png'
    },
    ['minecraft:jungle_wood'] = {
        mod = 'Minecraft',
        name = 'Jungle Wood',
        url = 'https://mine' .. 'craft.wiki/w/Jungle_Wood',
        image = 'Jungle Wood.png'
    },
    ['minecraft:kelp'] = {
        mod = 'Minecraft',
        name = 'Kelp',
        url = 'https://mine' .. 'craft.wiki/w/Kelp',
        image = 'Kelp.png'
    },
    ['minecraft:knowledge_book'] = {
        mod = 'Minecraft',
        name = 'Knowledge Book',
        url = 'https://mine' .. 'craft.wiki/w/Knowledge_Book',
        image = 'Knowledge Book.png'
    },
    ['minecraft:ladder'] = {
        mod = 'Minecraft',
        name = 'Ladder',
        url = 'https://mine' .. 'craft.wiki/w/Ladder',
        image = 'Ladder.png'
    },
    ['minecraft:lantern'] = {
        mod = 'Minecraft',
        name = 'Lantern',
        url = 'https://mine' .. 'craft.wiki/w/Lantern',
        image = 'Lantern.png'
    },
    ['minecraft:lapis_block'] = {
        mod = 'Minecraft',
        name = 'Block of Lapis Lazuli',
        url = 'https://mine' .. 'craft.wiki/w/Block_of_Lapis_Lazuli',
        image = 'Block of Lapis Lazuli.png'
    },
    ['minecraft:lapis_lazuli'] = {
        mod = 'Minecraft',
        name = 'Lapis Lazuli',
        url = 'https://mine' .. 'craft.wiki/w/Lapis_Lazuli',
        image = 'Lapis Lazuli.png'
    },
    ['minecraft:lapis_ore'] = {
        mod = 'Minecraft',
        name = 'Lapis Lazuli Ore',
        url = 'https://mine' .. 'craft.wiki/w/Lapis_Lazuli_Ore',
        image = 'Lapis Lazuli Ore.png'
    },
    ['minecraft:large_amethyst_bud'] = {
        mod = 'Minecraft',
        name = 'Large Amethyst Bud',
        url = 'https://mine' .. 'craft.wiki/w/Large_Amethyst_Bud',
        image = 'Large Amethyst Bud.png'
    },
    ['minecraft:large_fern'] = {
        mod = 'Minecraft',
        name = 'Large Fern',
        url = 'https://mine' .. 'craft.wiki/w/Large_Fern',
        image = 'Large Fern.png'
    },
    ['minecraft:lava_bucket'] = {
        mod = 'Minecraft',
        name = 'Lava Bucket',
        url = 'https://mine' .. 'craft.wiki/w/Lava_Bucket',
        image = 'Lava Bucket.png',
        info = 'Shift-Right-click the Drawer Slot to make that slot void excess items'
    },
    ['minecraft:lead'] = {
        mod = 'Minecraft',
        name = 'Lead',
        url = 'https://mine' .. 'craft.wiki/w/Lead',
        image = 'Lead.png'
    },
    ['minecraft:leather'] = {
        mod = 'Minecraft',
        name = 'Leather',
        url = 'https://mine' .. 'craft.wiki/w/Leather',
        image = 'Leather.png',
        shiftt = 'Can be made by smelting Rotten Flesh.'
    },
    ['minecraft:leather_boots'] = {
        mod = 'Minecraft',
        name = 'Leather Boots',
        url = 'https://mine' .. 'craft.wiki/w/Leather_Boots',
        image = 'Leather Boots.png'
    },
    ['minecraft:leather_chestplate'] = {
        mod = 'Minecraft',
        name = 'Leather Tunic',
        url = 'https://mine' .. 'craft.wiki/w/Leather_Tunic',
        image = 'Leather Tunic.png'
    },
    ['minecraft:leather_helmet'] = {
        mod = 'Minecraft',
        name = 'Leather Cap',
        url = 'https://mine' .. 'craft.wiki/w/Leather_Cap',
        image = 'Leather Cap.png'
    },
    ['minecraft:leather_horse_armor'] = {
        mod = 'Minecraft',
        name = 'Leather Horse Armor',
        url = 'https://mine' .. 'craft.wiki/w/Leather_Horse_Armor',
        image = 'Leather Horse Armor.png'
    },
    ['minecraft:leather_leggings'] = {
        mod = 'Minecraft',
        name = 'Leather Pants',
        url = 'https://mine' .. 'craft.wiki/w/Leather_Pants',
        image = 'Leather Pants.png'
    },
    ['minecraft:lectern'] = {
        mod = 'Minecraft',
        name = 'Lectern',
        url = 'https://mine' .. 'craft.wiki/w/Lectern',
        image = 'Lectern.png'
    },
    ['minecraft:lever'] = {
        mod = 'Minecraft',
        name = 'Lever',
        url = 'https://mine' .. 'craft.wiki/w/Lever',
        image = 'Lever.png'
    },
    ['minecraft:light'] = {
        mod = 'Minecraft',
        name = 'Light',
        url = 'https://mine' .. 'craft.wiki/w/Light',
        image = 'Light.png'
    },
    ['minecraft:light_blue_banner'] = {
        mod = 'Minecraft',
        name = 'Light Blue Banner',
        url = 'https://mine' .. 'craft.wiki/w/Light_Blue_Banner',
        image = 'Light Blue Banner.png'
    },
    ['minecraft:light_blue_bed'] = {
        mod = 'Minecraft',
        name = 'Light Blue Bed',
        url = 'https://mine' .. 'craft.wiki/w/Light_Blue_Bed',
        image = 'Light Blue Bed.png'
    },
    ['minecraft:light_blue_candle'] = {
        mod = 'Minecraft',
        name = 'Light Blue Candle',
        url = 'https://mine' .. 'craft.wiki/w/Light_Blue_Candle',
        image = 'Light Blue Candle.png'
    },
    ['minecraft:light_blue_carpet'] = {
        mod = 'Minecraft',
        name = 'Light Blue Carpet',
        url = 'https://mine' .. 'craft.wiki/w/Light_Blue_Carpet',
        image = 'Light Blue Carpet.png'
    },
    ['minecraft:light_blue_concrete'] = {
        mod = 'Minecraft',
        name = 'Light Blue Concrete',
        url = 'https://mine' .. 'craft.wiki/w/Light_Blue_Concrete',
        image = 'Light Blue Concrete.png'
    },
    ['minecraft:light_blue_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'Light Blue Concrete Powder',
        url = 'https://mine' .. 'craft.wiki/w/Light_Blue_Concrete_Powder',
        image = 'Light Blue Concrete Powder.png'
    },
    ['minecraft:light_blue_dye'] = {
        mod = 'Minecraft',
        name = 'Light Blue Dye',
        url = 'https://mine' .. 'craft.wiki/w/Light_Blue_Dye',
        image = 'Light Blue Dye.png'
    },
    ['minecraft:light_blue_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'Light Blue Glazed Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Light_Blue_Glazed_Terracotta',
        image = 'Light Blue Glazed Terracotta.png'
    },
    ['minecraft:light_blue_shulker_box'] = {
        mod = 'Minecraft',
        name = 'Light Blue Shulker Box',
        url = 'https://mine' .. 'craft.wiki/w/Light_Blue_Shulker_Box',
        image = 'Light Blue Shulker Box.png'
    },
    ['minecraft:light_blue_stained_glass'] = {
        mod = 'Minecraft',
        name = 'Light Blue Stained Glass',
        url = 'https://mine' .. 'craft.wiki/w/Light_Blue_Stained_Glass',
        image = 'Light Blue Stained Glass.png'
    },
    ['minecraft:light_blue_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'Light Blue Stained Glass Pane',
        url = 'https://mine' .. 'craft.wiki/w/Light_Blue_Stained_Glass_Pane',
        image = 'Light Blue Stained Glass Pane.png'
    },
    ['minecraft:light_blue_terracotta'] = {
        mod = 'Minecraft',
        name = 'Light Blue Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Light_Blue_Terracotta',
        image = 'Light Blue Terracotta.png'
    },
    ['minecraft:light_blue_wool'] = {
        mod = 'Minecraft',
        name = 'Light Blue Wool',
        url = 'https://mine' .. 'craft.wiki/w/Light_Blue_Wool',
        image = 'Light Blue Wool.png'
    },
    ['minecraft:light_gray_banner'] = {
        mod = 'Minecraft',
        name = 'Light Gray Banner',
        url = 'https://mine' .. 'craft.wiki/w/Light_Gray_Banner',
        image = 'Light Gray Banner.png'
    },
    ['minecraft:light_gray_bed'] = {
        mod = 'Minecraft',
        name = 'Light Gray Bed',
        url = 'https://mine' .. 'craft.wiki/w/Light_Gray_Bed',
        image = 'Light Gray Bed.png'
    },
    ['minecraft:light_gray_candle'] = {
        mod = 'Minecraft',
        name = 'Light Gray Candle',
        url = 'https://mine' .. 'craft.wiki/w/Light_Gray_Candle',
        image = 'Light Gray Candle.png'
    },
    ['minecraft:light_gray_carpet'] = {
        mod = 'Minecraft',
        name = 'Light Gray Carpet',
        url = 'https://mine' .. 'craft.wiki/w/Light_Gray_Carpet',
        image = 'Light Gray Carpet.png'
    },
    ['minecraft:light_gray_concrete'] = {
        mod = 'Minecraft',
        name = 'Light Gray Concrete',
        url = 'https://mine' .. 'craft.wiki/w/Light_Gray_Concrete',
        image = 'Light Gray Concrete.png'
    },
    ['minecraft:light_gray_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'Light Gray Concrete Powder',
        url = 'https://mine' .. 'craft.wiki/w/Light_Gray_Concrete_Powder',
        image = 'Light Gray Concrete Powder.png'
    },
    ['minecraft:light_gray_dye'] = {
        mod = 'Minecraft',
        name = 'Light Gray Dye',
        url = 'https://mine' .. 'craft.wiki/w/Light_Gray_Dye',
        image = 'Light Gray Dye.png'
    },
    ['minecraft:light_gray_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'Light Gray Glazed Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Light_Gray_Glazed_Terracotta',
        image = 'Light Gray Glazed Terracotta.png'
    },
    ['minecraft:light_gray_shulker_box'] = {
        mod = 'Minecraft',
        name = 'Light Gray Shulker Box',
        url = 'https://mine' .. 'craft.wiki/w/Light_Gray_Shulker_Box',
        image = 'Light Gray Shulker Box.png'
    },
    ['minecraft:light_gray_stained_glass'] = {
        mod = 'Minecraft',
        name = 'Light Gray Stained Glass',
        url = 'https://mine' .. 'craft.wiki/w/Light_Gray_Stained_Glass',
        image = 'Light Gray Stained Glass.png'
    },
    ['minecraft:light_gray_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'Light Gray Stained Glass Pane',
        url = 'https://mine' .. 'craft.wiki/w/Light_Gray_Stained_Glass_Pane',
        image = 'Light Gray Stained Glass Pane.png'
    },
    ['minecraft:light_gray_terracotta'] = {
        mod = 'Minecraft',
        name = 'Light Gray Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Light_Gray_Terracotta',
        image = 'Light Gray Terracotta.png'
    },
    ['minecraft:light_gray_wool'] = {
        mod = 'Minecraft',
        name = 'Light Gray Wool',
        url = 'https://mine' .. 'craft.wiki/w/Light_Gray_Wool',
        image = 'Light Gray Wool.png'
    },
    ['minecraft:light_weighted_pressure_plate'] = {
        mod = 'Minecraft',
        name = 'Light Weighted Pressure Plate',
        url = 'https://mine' .. 'craft.wiki/w/Light_Weighted_Pressure_Plate',
        image = 'Light Weighted Pressure Plate.png'
    },
    ['minecraft:lightning_rod'] = {
        mod = 'Minecraft',
        name = 'Lightning Rod',
        url = 'https://mine' .. 'craft.wiki/w/Lightning_Rod',
        image = 'Lightning Rod.png'
    },
    ['minecraft:lilac'] = {
        mod = 'Minecraft',
        name = 'Lilac',
        url = 'https://mine' .. 'craft.wiki/w/Lilac',
        image = 'Lilac.png'
    },
    ['minecraft:lily_of_the_valley'] = {
        mod = 'Minecraft',
        name = 'Lily of the Valley',
        url = 'https://mine' .. 'craft.wiki/w/Lily_of_the_Valley',
        image = 'Lily of the Valley.png'
    },
    ['minecraft:lily_pad'] = {
        mod = 'Minecraft',
        name = 'Lily Pad',
        url = 'https://mine' .. 'craft.wiki/w/Lily_Pad',
        image = 'Lily Pad.png'
    },
    ['minecraft:lime_banner'] = {
        mod = 'Minecraft',
        name = 'Lime Banner',
        url = 'https://mine' .. 'craft.wiki/w/Lime_Banner',
        image = 'Lime Banner.png'
    },
    ['minecraft:lime_bed'] = {
        mod = 'Minecraft',
        name = 'Lime Bed',
        url = 'https://mine' .. 'craft.wiki/w/Lime_Bed',
        image = 'Lime Bed.png'
    },
    ['minecraft:lime_candle'] = {
        mod = 'Minecraft',
        name = 'Lime Candle',
        url = 'https://mine' .. 'craft.wiki/w/Lime_Candle',
        image = 'Lime Candle.png'
    },
    ['minecraft:lime_carpet'] = {
        mod = 'Minecraft',
        name = 'Lime Carpet',
        url = 'https://mine' .. 'craft.wiki/w/Lime_Carpet',
        image = 'Lime Carpet.png'
    },
    ['minecraft:lime_concrete'] = {
        mod = 'Minecraft',
        name = 'Lime Concrete',
        url = 'https://mine' .. 'craft.wiki/w/Lime_Concrete',
        image = 'Lime Concrete.png'
    },
    ['minecraft:lime_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'Lime Concrete Powder',
        url = 'https://mine' .. 'craft.wiki/w/Lime_Concrete_Powder',
        image = 'Lime Concrete Powder.png'
    },
    ['minecraft:lime_dye'] = {
        mod = 'Minecraft',
        name = 'Lime Dye',
        url = 'https://mine' .. 'craft.wiki/w/Lime_Dye',
        image = 'Lime Dye.png'
    },
    ['minecraft:lime_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'Lime Glazed Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Lime_Glazed_Terracotta',
        image = 'Lime Glazed Terracotta.png'
    },
    ['minecraft:lime_shulker_box'] = {
        mod = 'Minecraft',
        name = 'Lime Shulker Box',
        url = 'https://mine' .. 'craft.wiki/w/Lime_Shulker_Box',
        image = 'Lime Shulker Box.png'
    },
    ['minecraft:lime_stained_glass'] = {
        mod = 'Minecraft',
        name = 'Lime Stained Glass',
        url = 'https://mine' .. 'craft.wiki/w/Lime_Stained_Glass',
        image = 'Lime Stained Glass.png'
    },
    ['minecraft:lime_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'Lime Stained Glass Pane',
        url = 'https://mine' .. 'craft.wiki/w/Lime_Stained_Glass_Pane',
        image = 'Lime Stained Glass Pane.png'
    },
    ['minecraft:lime_terracotta'] = {
        mod = 'Minecraft',
        name = 'Lime Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Lime_Terracotta',
        image = 'Lime Terracotta.png'
    },
    ['minecraft:lime_wool'] = {
        mod = 'Minecraft',
        name = 'Lime Wool',
        url = 'https://mine' .. 'craft.wiki/w/Lime_Wool',
        image = 'Lime Wool.png'
    },
    ['minecraft:lingering_potion'] = {
        mod = 'Minecraft',
        name = 'Lingering Potion',
        url = 'https://mine' .. 'craft.wiki/w/Lingering_Potion',
        image = 'Lingering Potion.png'
    },
    ['minecraft:llama_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Llama Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Llama_Spawn_Egg',
        image = 'Llama Spawn Egg.png'
    },
    ['minecraft:lodestone'] = {
        mod = 'Minecraft',
        name = 'Lodestone',
        url = 'https://mine' .. 'craft.wiki/w/Lodestone',
        image = 'Lodestone.png'
    },
    ['minecraft:loom'] = {
        mod = 'Minecraft',
        name = 'Loom',
        url = 'https://mine' .. 'craft.wiki/w/Loom',
        image = 'Loom.png'
    },
    ['minecraft:magenta_banner'] = {
        mod = 'Minecraft',
        name = 'Magenta Banner',
        url = 'https://mine' .. 'craft.wiki/w/Magenta_Banner',
        image = 'Magenta Banner.png'
    },
    ['minecraft:magenta_bed'] = {
        mod = 'Minecraft',
        name = 'Magenta Bed',
        url = 'https://mine' .. 'craft.wiki/w/Magenta_Bed',
        image = 'Magenta Bed.png'
    },
    ['minecraft:magenta_candle'] = {
        mod = 'Minecraft',
        name = 'Magenta Candle',
        url = 'https://mine' .. 'craft.wiki/w/Magenta_Candle',
        image = 'Magenta Candle.png'
    },
    ['minecraft:magenta_carpet'] = {
        mod = 'Minecraft',
        name = 'Magenta Carpet',
        url = 'https://mine' .. 'craft.wiki/w/Magenta_Carpet',
        image = 'Magenta Carpet.png'
    },
    ['minecraft:magenta_concrete'] = {
        mod = 'Minecraft',
        name = 'Magenta Concrete',
        url = 'https://mine' .. 'craft.wiki/w/Magenta_Concrete',
        image = 'Magenta Concrete.png'
    },
    ['minecraft:magenta_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'Magenta Concrete Powder',
        url = 'https://mine' .. 'craft.wiki/w/Magenta_Concrete_Powder',
        image = 'Magenta Concrete Powder.png'
    },
    ['minecraft:magenta_dye'] = {
        mod = 'Minecraft',
        name = 'Magenta Dye',
        url = 'https://mine' .. 'craft.wiki/w/Magenta_Dye',
        image = 'Magenta Dye.png'
    },
    ['minecraft:magenta_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'Magenta Glazed Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Magenta_Glazed_Terracotta',
        image = 'Magenta Glazed Terracotta.png'
    },
    ['minecraft:magenta_shulker_box'] = {
        mod = 'Minecraft',
        name = 'Magenta Shulker Box',
        url = 'https://mine' .. 'craft.wiki/w/Magenta_Shulker_Box',
        image = 'Magenta Shulker Box.png'
    },
    ['minecraft:magenta_stained_glass'] = {
        mod = 'Minecraft',
        name = 'Magenta Stained Glass',
        url = 'https://mine' .. 'craft.wiki/w/Magenta_Stained_Glass',
        image = 'Magenta Stained Glass.png'
    },
    ['minecraft:magenta_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'Magenta Stained Glass Pane',
        url = 'https://mine' .. 'craft.wiki/w/Magenta_Stained_Glass_Pane',
        image = 'Magenta Stained Glass Pane.png'
    },
    ['minecraft:magenta_terracotta'] = {
        mod = 'Minecraft',
        name = 'Magenta Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Magenta_Terracotta',
        image = 'Magenta Terracotta.png'
    },
    ['minecraft:magenta_wool'] = {
        mod = 'Minecraft',
        name = 'Magenta Wool',
        url = 'https://mine' .. 'craft.wiki/w/Magenta_Wool',
        image = 'Magenta Wool.png'
    },
    ['minecraft:magma_block'] = {
        mod = 'Minecraft',
        name = 'Magma Block',
        url = 'https://mine' .. 'craft.wiki/w/Magma_Block',
        image = 'Magma Block.png'
    },
    ['minecraft:magma_cream'] = {
        mod = 'Minecraft',
        name = 'Magma Cream',
        url = 'https://mine' .. 'craft.wiki/w/Magma_Cream',
        image = 'Magma Cream.png'
    },
    ['minecraft:magma_cube_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Magma Cube Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Magma_Cube_Spawn_Egg',
        image = 'Magma Cube Spawn Egg.png'
    },
    ['minecraft:map'] = {
        mod = 'Minecraft',
        name = 'Empty Map',
        url = 'https://mine' .. 'craft.wiki/w/Empty_Map',
        image = 'Empty Map.png'
    },
    ['minecraft:medium_amethyst_bud'] = {
        mod = 'Minecraft',
        name = 'Medium Amethyst Bud',
        url = 'https://mine' .. 'craft.wiki/w/Medium_Amethyst_Bud',
        image = 'Medium Amethyst Bud.png'
    },
    ['minecraft:melon'] = {
        mod = 'Minecraft',
        name = 'Melon',
        url = 'https://mine' .. 'craft.wiki/w/Melon',
        image = 'Melon.png'
    },
    ['minecraft:melon_seeds'] = {
        mod = 'Minecraft',
        name = 'Melon Seeds',
        url = 'https://mine' .. 'craft.wiki/w/Melon_Seeds',
        image = 'Melon Seeds.png'
    },
    ['minecraft:melon_slice'] = {
        mod = 'Minecraft',
        name = 'Melon Slice',
        food = {
            hunger = 2,
            saturation = 1.2
        },
        url = 'https://mine' .. 'craft.wiki/w/Melon_Slice',
        image = 'Melon Slice.png'
    },
    ['minecraft:milk_bucket'] = {
        mod = 'Minecraft',
        name = 'Milk Bucket',
        url = 'https://mine' .. 'craft.wiki/w/Milk_Bucket',
        image = 'Milk Bucket.png'
    },
    ['minecraft:minecart'] = {
        mod = 'Minecraft',
        name = 'Minecart',
        url = 'https://mine' .. 'craft.wiki/w/Minecart',
        image = 'Minecart.png'
    },
    ['minecraft:mojang_banner_pattern'] = {
        mod = 'Minecraft',
        name = 'Thing Banner Pattern',
        url = 'https://mine' .. 'craft.wiki/w/Thing_Banner_Pattern',
        image = 'Thing Banner Pattern.png'
    },
    ['minecraft:mooshroom_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Mooshroom Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Mooshroom_Spawn_Egg',
        image = 'Mooshroom Spawn Egg.png'
    },
    ['minecraft:moss_block'] = {
        mod = 'Minecraft',
        name = 'Moss Block',
        url = 'https://mine' .. 'craft.wiki/w/Moss_Block',
        image = 'Moss Block.png'
    },
    ['minecraft:moss_carpet'] = {
        mod = 'Minecraft',
        name = 'Moss Carpet',
        url = 'https://mine' .. 'craft.wiki/w/Moss_Carpet',
        image = 'Moss Carpet.png'
    },
    ['minecraft:mossy_cobblestone'] = {
        mod = 'Minecraft',
        name = 'Mossy Cobblestone',
        url = 'https://mine' .. 'craft.wiki/w/Mossy_Cobblestone',
        image = 'Mossy Cobblestone.png'
    },
    ['minecraft:mossy_cobblestone_slab'] = {
        mod = 'Minecraft',
        name = 'Mossy Cobblestone Slab',
        url = 'https://mine' .. 'craft.wiki/w/Mossy_Cobblestone_Slab',
        image = 'Mossy Cobblestone Slab.png'
    },
    ['minecraft:mossy_cobblestone_stairs'] = {
        mod = 'Minecraft',
        name = 'Mossy Cobblestone Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Mossy_Cobblestone_Stairs',
        image = 'Mossy Cobblestone Stairs.png'
    },
    ['minecraft:mossy_cobblestone_wall'] = {
        mod = 'Minecraft',
        name = 'Mossy Cobblestone Wall',
        url = 'https://mine' .. 'craft.wiki/w/Mossy_Cobblestone_Wall',
        image = 'Mossy Cobblestone Wall.png'
    },
    ['minecraft:mossy_stone_brick_slab'] = {
        mod = 'Minecraft',
        name = 'Mossy Stone Brick Slab',
        url = 'https://mine' .. 'craft.wiki/w/Mossy_Stone_Brick_Slab',
        image = 'Mossy Stone Brick Slab.png'
    },
    ['minecraft:mossy_stone_brick_stairs'] = {
        mod = 'Minecraft',
        name = 'Mossy Stone Brick Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Mossy_Stone_Brick_Stairs',
        image = 'Mossy Stone Brick Stairs.png'
    },
    ['minecraft:mossy_stone_brick_wall'] = {
        mod = 'Minecraft',
        name = 'Mossy Stone Brick Wall',
        url = 'https://mine' .. 'craft.wiki/w/Mossy_Stone_Brick_Wall',
        image = 'Mossy Stone Brick Wall.png'
    },
    ['minecraft:mossy_stone_bricks'] = {
        mod = 'Minecraft',
        name = 'Mossy Stone Bricks',
        url = 'https://mine' .. 'craft.wiki/w/Mossy_Stone_Bricks',
        image = 'Mossy Stone Bricks.png'
    },
    ['minecraft:mule_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Mule Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Mule_Spawn_Egg',
        image = 'Mule Spawn Egg.png'
    },
    ['minecraft:mushroom_stem'] = {
        mod = 'Minecraft',
        name = 'Mushroom Stem',
        url = 'https://mine' .. 'craft.wiki/w/Mushroom_Stem',
        image = 'Mushroom Stem.png'
    },
    ['minecraft:mushroom_stew'] = {
        mod = 'Minecraft',
        name = 'Mushroom Stew',
        food = {
            hunger = 6,
            saturation = 7.2
        },
        url = 'https://mine' .. 'craft.wiki/w/Mushroom_Stew',
        image = 'Mushroom Stew.png'
    },
    ['minecraft:music_disc_11'] = {
        mod = 'Minecraft',
        name = 'Music Disc 11',
        url = 'https://mine' .. 'craft.wiki/w/Music_Disc_11',
        image = 'Music Disc 11.png'
    },
    ['minecraft:music_disc_13'] = {
        mod = 'Minecraft',
        name = 'Music Disc 13',
        url = 'https://mine' .. 'craft.wiki/w/Music_Disc_13',
        image = 'Music Disc 13.png'
    },
    ['minecraft:music_disc_blocks'] = {
        mod = 'Minecraft',
        name = 'Music Disc Blocks',
        url = 'https://mine' .. 'craft.wiki/w/Music_Disc_Blocks',
        image = 'Music Disc Blocks.png'
    },
    ['minecraft:music_disc_cat'] = {
        mod = 'Minecraft',
        name = 'Music Disc Cat',
        url = 'https://mine' .. 'craft.wiki/w/Music_Disc_Cat',
        image = 'Music Disc Cat.png'
    },
    ['minecraft:music_disc_chirp'] = {
        mod = 'Minecraft',
        name = 'Music Disc Chirp',
        url = 'https://mine' .. 'craft.wiki/w/Music_Disc_Chirp',
        image = 'Music Disc Chirp.png'
    },
    ['minecraft:music_disc_far'] = {
        mod = 'Minecraft',
        name = 'Music Disc Far',
        url = 'https://mine' .. 'craft.wiki/w/Music_Disc_Far',
        image = 'Music Disc Far.png'
    },
    ['minecraft:music_disc_mall'] = {
        mod = 'Minecraft',
        name = 'Music Disc Mall',
        url = 'https://mine' .. 'craft.wiki/w/Music_Disc_Mall',
        image = 'Music Disc Mall.png'
    },
    ['minecraft:music_disc_mellohi'] = {
        mod = 'Minecraft',
        name = 'Music Disc Mellohi',
        url = 'https://mine' .. 'craft.wiki/w/Music_Disc_Mellohi',
        image = 'Music Disc Mellohi.png'
    },
    ['minecraft:music_disc_otherside'] = {
        mod = 'Minecraft',
        name = 'Music Disc Otherside',
        url = 'https://mine' .. 'craft.wiki/w/Music_Disc_Otherside',
        image = 'Music Disc Otherside.png'
    },
    ['minecraft:music_disc_pigstep'] = {
        mod = 'Minecraft',
        name = 'Music Disc Pigstep',
        url = 'https://mine' .. 'craft.wiki/w/Music_Disc_Pigstep',
        image = 'Music Disc Pigstep.png'
    },
    ['minecraft:music_disc_stal'] = {
        mod = 'Minecraft',
        name = 'Music Disc Stal',
        url = 'https://mine' .. 'craft.wiki/w/Music_Disc_Stal',
        image = 'Music Disc Stal.png'
    },
    ['minecraft:music_disc_strad'] = {
        mod = 'Minecraft',
        name = 'Music Disc Strad',
        url = 'https://mine' .. 'craft.wiki/w/Music_Disc_Strad',
        image = 'Music Disc Strad.png'
    },
    ['minecraft:music_disc_wait'] = {
        mod = 'Minecraft',
        name = 'Music Disc Wait',
        url = 'https://mine' .. 'craft.wiki/w/Music_Disc_Wait',
        image = 'Music Disc Wait.png'
    },
    ['minecraft:music_disc_ward'] = {
        mod = 'Minecraft',
        name = 'Music Disc Ward',
        url = 'https://mine' .. 'craft.wiki/w/Music_Disc_Ward',
        image = 'Music Disc Ward.png'
    },
    ['minecraft:mutton'] = {
        mod = 'Minecraft',
        name = 'Raw Mutton',
        food = {
            hunger = 2,
            saturation = 1.2
        },
        url = 'https://mine' .. 'craft.wiki/w/Raw_Mutton',
        image = 'Raw Mutton.png'
    },
    ['minecraft:mycelium'] = {
        mod = 'Minecraft',
        name = 'Mycelium',
        url = 'https://mine' .. 'craft.wiki/w/Mycelium',
        image = 'Mycelium.png'
    },
    ['minecraft:name_tag'] = {
        mod = 'Minecraft',
        name = 'Name Tag',
        url = 'https://mine' .. 'craft.wiki/w/Name_Tag',
        image = 'Name Tag.png'
    },
    ['minecraft:nautilus_shell'] = {
        mod = 'Minecraft',
        name = 'Nautilus Shell',
        url = 'https://mine' .. 'craft.wiki/w/Nautilus_Shell',
        image = 'Nautilus Shell.png'
    },
    ['minecraft:nether_brick'] = {
        mod = 'Minecraft',
        name = 'Nether Brick',
        url = 'https://mine' .. 'craft.wiki/w/Nether_Brick',
        image = 'Nether Brick.png'
    },
    ['minecraft:nether_brick_fence'] = {
        mod = 'Minecraft',
        name = 'Nether Brick Fence',
        url = 'https://mine' .. 'craft.wiki/w/Nether_Brick_Fence',
        image = 'Nether Brick Fence.png'
    },
    ['minecraft:nether_brick_slab'] = {
        mod = 'Minecraft',
        name = 'Nether Brick Slab',
        url = 'https://mine' .. 'craft.wiki/w/Nether_Brick_Slab',
        image = 'Nether Brick Slab.png'
    },
    ['minecraft:nether_brick_stairs'] = {
        mod = 'Minecraft',
        name = 'Nether Brick Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Nether_Brick_Stairs',
        image = 'Nether Brick Stairs.png'
    },
    ['minecraft:nether_brick_wall'] = {
        mod = 'Minecraft',
        name = 'Nether Brick Wall',
        url = 'https://mine' .. 'craft.wiki/w/Nether_Brick_Wall',
        image = 'Nether Brick Wall.png'
    },
    ['minecraft:nether_bricks'] = {
        mod = 'Minecraft',
        name = 'Nether Bricks',
        url = 'https://mine' .. 'craft.wiki/w/Nether_Bricks',
        image = 'Nether Bricks.png'
    },
    ['minecraft:nether_gold_ore'] = {
        mod = 'Minecraft',
        name = 'Nether Gold Ore',
        url = 'https://mine' .. 'craft.wiki/w/Nether_Gold_Ore',
        image = 'Nether Gold Ore.png'
    },
    ['minecraft:nether_quartz_ore'] = {
        mod = 'Minecraft',
        name = 'Nether Quartz Ore',
        url = 'https://mine' .. 'craft.wiki/w/Nether_Quartz_Ore',
        image = 'Nether Quartz Ore.png'
    },
    ['minecraft:nether_sprouts'] = {
        mod = 'Minecraft',
        name = 'Nether Sprouts',
        url = 'https://mine' .. 'craft.wiki/w/Nether_Sprouts',
        image = 'Nether Sprouts.png'
    },
    ['minecraft:nether_star'] = {
        mod = 'Minecraft',
        name = 'Nether Star',
        url = 'https://mine' .. 'craft.wiki/w/Nether_Star',
        image = 'Nether Star.png'
    },
    ['minecraft:nether_wart'] = {
        mod = 'Minecraft',
        name = 'Nether Wart',
        url = 'https://mine' .. 'craft.wiki/w/Nether_Wart',
        image = 'Nether Wart.png',
        shiftt = 'Found underground on The Moon.'
    },
    ['minecraft:nether_wart_block'] = {
        mod = 'Minecraft',
        name = 'Nether Wart Block',
        url = 'https://mine' .. 'craft.wiki/w/Nether_Wart_Block',
        image = 'Nether Wart Block.png'
    },
    ['minecraft:netherite_axe'] = {
        mod = 'Minecraft',
        name = 'Netherite Axe',
        url = 'https://mine' .. 'craft.wiki/w/Netherite_Axe',
        image = 'Netherite Axe.png'
    },
    ['minecraft:netherite_block'] = {
        mod = 'Minecraft',
        name = 'Block of Netherite',
        url = 'https://mine' .. 'craft.wiki/w/Block_of_Netherite',
        image = 'Block of Netherite.png'
    },
    ['minecraft:netherite_boots'] = {
        mod = 'Minecraft',
        name = 'Netherite Boots',
        url = 'https://mine' .. 'craft.wiki/w/Netherite_Boots',
        image = 'Netherite Boots.png'
    },
    ['minecraft:netherite_chestplate'] = {
        mod = 'Minecraft',
        name = 'Netherite Chestplate',
        url = 'https://mine' .. 'craft.wiki/w/Netherite_Chestplate',
        image = 'Netherite Chestplate.png'
    },
    ['minecraft:netherite_helmet'] = {
        mod = 'Minecraft',
        name = 'Netherite Helmet',
        url = 'https://mine' .. 'craft.wiki/w/Netherite_Helmet',
        image = 'Netherite Helmet.png'
    },
    ['minecraft:netherite_hoe'] = {
        mod = 'Minecraft',
        name = 'Netherite Hoe',
        url = 'https://mine' .. 'craft.wiki/w/Netherite_Hoe',
        image = 'Netherite Hoe.png'
    },
    ['minecraft:netherite_ingot'] = {
        mod = 'Minecraft',
        name = 'Netherite Ingot',
        url = 'https://mine' .. 'craft.wiki/w/Netherite_Ingot',
        image = 'Netherite Ingot.png'
    },
    ['minecraft:netherite_leggings'] = {
        mod = 'Minecraft',
        name = 'Netherite Leggings',
        url = 'https://mine' .. 'craft.wiki/w/Netherite_Leggings',
        image = 'Netherite Leggings.png'
    },
    ['minecraft:netherite_pickaxe'] = {
        mod = 'Minecraft',
        name = 'Netherite Pickaxe',
        url = 'https://mine' .. 'craft.wiki/w/Netherite_Pickaxe',
        image = 'Netherite Pickaxe.png'
    },
    ['minecraft:netherite_scrap'] = {
        mod = 'Minecraft',
        name = 'Netherite Scrap',
        url = 'https://mine' .. 'craft.wiki/w/Netherite_Scrap',
        image = 'Netherite Scrap.png'
    },
    ['minecraft:netherite_shovel'] = {
        mod = 'Minecraft',
        name = 'Netherite Shovel',
        url = 'https://mine' .. 'craft.wiki/w/Netherite_Shovel',
        image = 'Netherite Shovel.png'
    },
    ['minecraft:netherite_sword'] = {
        mod = 'Minecraft',
        name = 'Netherite Sword',
        url = 'https://mine' .. 'craft.wiki/w/Netherite_Sword',
        image = 'Netherite Sword.png'
    },
    ['minecraft:netherrack'] = {
        mod = 'Minecraft',
        name = 'Netherrack',
        url = 'https://mine' .. 'craft.wiki/w/Netherrack',
        image = 'Netherrack.png'
    },
    ['minecraft:note_block'] = {
        mod = 'Minecraft',
        name = 'Note Block',
        url = 'https://mine' .. 'craft.wiki/w/Note_Block',
        image = 'Note Block.png'
    },
    ['minecraft:oak_boat'] = {
        mod = 'Minecraft',
        name = 'Oak Boat',
        url = 'https://mine' .. 'craft.wiki/w/Oak_Boat',
        image = 'Oak Boat.png'
    },
    ['minecraft:oak_button'] = {
        mod = 'Minecraft',
        name = 'Oak Button',
        url = 'https://mine' .. 'craft.wiki/w/Oak_Button',
        image = 'Oak Button.png'
    },
    ['minecraft:oak_door'] = {
        mod = 'Minecraft',
        name = 'Oak Door',
        url = 'https://mine' .. 'craft.wiki/w/Oak_Door',
        image = 'Oak Door.png'
    },
    ['minecraft:oak_fence'] = {
        mod = 'Minecraft',
        name = 'Oak Fence',
        url = 'https://mine' .. 'craft.wiki/w/Oak_Fence',
        image = 'Oak Fence.png'
    },
    ['minecraft:oak_fence_gate'] = {
        mod = 'Minecraft',
        name = 'Oak Fence Gate',
        url = 'https://mine' .. 'craft.wiki/w/Oak_Fence_Gate',
        image = 'Oak Fence Gate.png'
    },
    ['minecraft:oak_leaves'] = {
        mod = 'Minecraft',
        name = 'Oak Leaves',
        url = 'https://mine' .. 'craft.wiki/w/Oak_Leaves',
        image = 'Oak Leaves.png'
    },
    ['minecraft:oak_log'] = {
        mod = 'Minecraft',
        name = 'Oak Log',
        url = 'https://mine' .. 'craft.wiki/w/Oak_Log',
        image = 'Oak Log.png'
    },
    ['minecraft:oak_planks'] = {
        mod = 'Minecraft',
        name = 'Oak Planks',
        url = 'https://mine' .. 'craft.wiki/w/Oak_Planks',
        image = 'Oak Planks.png'
    },
    ['minecraft:oak_pressure_plate'] = {
        mod = 'Minecraft',
        name = 'Oak Pressure Plate',
        url = 'https://mine' .. 'craft.wiki/w/Oak_Pressure_Plate',
        image = 'Oak Pressure Plate.png'
    },
    ['minecraft:oak_sapling'] = {
        mod = 'Minecraft',
        name = 'Oak Sapling',
        url = 'https://mine' .. 'craft.wiki/w/Oak_Sapling',
        image = 'Oak Sapling.png'
    },
    ['minecraft:oak_sign'] = {
        mod = 'Minecraft',
        name = 'Oak Sign',
        url = 'https://mine' .. 'craft.wiki/w/Oak_Sign',
        image = 'Oak Sign.png'
    },
    ['minecraft:oak_slab'] = {
        mod = 'Minecraft',
        name = 'Oak Slab',
        url = 'https://mine' .. 'craft.wiki/w/Oak_Slab',
        image = 'Oak Slab.png'
    },
    ['minecraft:oak_stairs'] = {
        mod = 'Minecraft',
        name = 'Oak Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Oak_Stairs',
        image = 'Oak Stairs.png'
    },
    ['minecraft:oak_trapdoor'] = {
        mod = 'Minecraft',
        name = 'Oak Trapdoor',
        url = 'https://mine' .. 'craft.wiki/w/Oak_Trapdoor',
        image = 'Oak Trapdoor.png'
    },
    ['minecraft:oak_wood'] = {
        mod = 'Minecraft',
        name = 'Oak Wood',
        url = 'https://mine' .. 'craft.wiki/w/Oak_Wood',
        image = 'Oak Wood.png'
    },
    ['minecraft:observer'] = {
        mod = 'Minecraft',
        name = 'Observer',
        url = 'https://mine' .. 'craft.wiki/w/Observer',
        image = 'Observer.png'
    },
    ['minecraft:obsidian'] = {
        mod = 'Minecraft',
        name = 'Obsidian',
        url = 'https://mine' .. 'craft.wiki/w/Obsidian',
        image = 'Obsidian.png',
        shiftt = 'Nether is Disabled. Nether content is distributed across planets. Follow the questbook for more information.'
    },
    ['minecraft:ocelot_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Ocelot Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Ocelot_Spawn_Egg',
        image = 'Ocelot Spawn Egg.png'
    },
    ['minecraft:orange_banner'] = {
        mod = 'Minecraft',
        name = 'Orange Banner',
        url = 'https://mine' .. 'craft.wiki/w/Orange_Banner',
        image = 'Orange Banner.png'
    },
    ['minecraft:orange_bed'] = {
        mod = 'Minecraft',
        name = 'Orange Bed',
        url = 'https://mine' .. 'craft.wiki/w/Orange_Bed',
        image = 'Orange Bed.png'
    },
    ['minecraft:orange_candle'] = {
        mod = 'Minecraft',
        name = 'Orange Candle',
        url = 'https://mine' .. 'craft.wiki/w/Orange_Candle',
        image = 'Orange Candle.png'
    },
    ['minecraft:orange_carpet'] = {
        mod = 'Minecraft',
        name = 'Orange Carpet',
        url = 'https://mine' .. 'craft.wiki/w/Orange_Carpet',
        image = 'Orange Carpet.png'
    },
    ['minecraft:orange_concrete'] = {
        mod = 'Minecraft',
        name = 'Orange Concrete',
        url = 'https://mine' .. 'craft.wiki/w/Orange_Concrete',
        image = 'Orange Concrete.png'
    },
    ['minecraft:orange_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'Orange Concrete Powder',
        url = 'https://mine' .. 'craft.wiki/w/Orange_Concrete_Powder',
        image = 'Orange Concrete Powder.png'
    },
    ['minecraft:orange_dye'] = {
        mod = 'Minecraft',
        name = 'Orange Dye',
        url = 'https://mine' .. 'craft.wiki/w/Orange_Dye',
        image = 'Orange Dye.png'
    },
    ['minecraft:orange_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'Orange Glazed Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Orange_Glazed_Terracotta',
        image = 'Orange Glazed Terracotta.png'
    },
    ['minecraft:orange_shulker_box'] = {
        mod = 'Minecraft',
        name = 'Orange Shulker Box',
        url = 'https://mine' .. 'craft.wiki/w/Orange_Shulker_Box',
        image = 'Orange Shulker Box.png'
    },
    ['minecraft:orange_stained_glass'] = {
        mod = 'Minecraft',
        name = 'Orange Stained Glass',
        url = 'https://mine' .. 'craft.wiki/w/Orange_Stained_Glass',
        image = 'Orange Stained Glass.png'
    },
    ['minecraft:orange_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'Orange Stained Glass Pane',
        url = 'https://mine' .. 'craft.wiki/w/Orange_Stained_Glass_Pane',
        image = 'Orange Stained Glass Pane.png'
    },
    ['minecraft:orange_terracotta'] = {
        mod = 'Minecraft',
        name = 'Orange Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Orange_Terracotta',
        image = 'Orange Terracotta.png'
    },
    ['minecraft:orange_tulip'] = {
        mod = 'Minecraft',
        name = 'Orange Tulip',
        url = 'https://mine' .. 'craft.wiki/w/Orange_Tulip',
        image = 'Orange Tulip.png'
    },
    ['minecraft:orange_wool'] = {
        mod = 'Minecraft',
        name = 'Orange Wool',
        url = 'https://mine' .. 'craft.wiki/w/Orange_Wool',
        image = 'Orange Wool.png'
    },
    ['minecraft:oxeye_daisy'] = {
        mod = 'Minecraft',
        name = 'Oxeye Daisy',
        url = 'https://mine' .. 'craft.wiki/w/Oxeye_Daisy',
        image = 'Oxeye Daisy.png'
    },
    ['minecraft:oxidized_copper'] = {
        mod = 'Minecraft',
        name = 'Oxidized Copper',
        url = 'https://mine' .. 'craft.wiki/w/Oxidized_Copper',
        image = 'Oxidized Copper.png'
    },
    ['minecraft:oxidized_cut_copper'] = {
        mod = 'Minecraft',
        name = 'Oxidized Cut Copper',
        url = 'https://mine' .. 'craft.wiki/w/Oxidized_Cut_Copper',
        image = 'Oxidized Cut Copper.png'
    },
    ['minecraft:oxidized_cut_copper_slab'] = {
        mod = 'Minecraft',
        name = 'Oxidized Cut Copper Slab',
        url = 'https://mine' .. 'craft.wiki/w/Oxidized_Cut_Copper_Slab',
        image = 'Oxidized Cut Copper Slab.png'
    },
    ['minecraft:oxidized_cut_copper_stairs'] = {
        mod = 'Minecraft',
        name = 'Oxidized Cut Copper Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Oxidized_Cut_Copper_Stairs',
        image = 'Oxidized Cut Copper Stairs.png'
    },
    ['minecraft:packed_ice'] = {
        mod = 'Minecraft',
        name = 'Packed Ice',
        url = 'https://mine' .. 'craft.wiki/w/Packed_Ice',
        image = 'Packed Ice.png'
    },
    ['minecraft:painting'] = {
        mod = 'Minecraft',
        name = 'Painting',
        url = 'https://mine' .. 'craft.wiki/w/Painting',
        image = 'Painting.png'
    },
    ['minecraft:panda_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Panda Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Panda_Spawn_Egg',
        image = 'Panda Spawn Egg.png'
    },
    ['minecraft:paper'] = {
        mod = 'Minecraft',
        name = 'Paper',
        url = 'https://mine' .. 'craft.wiki/w/Paper',
        image = 'Paper.png'
    },
    ['minecraft:parrot_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Parrot Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Parrot_Spawn_Egg',
        image = 'Parrot Spawn Egg.png'
    },
    ['minecraft:peony'] = {
        mod = 'Minecraft',
        name = 'Peony',
        url = 'https://mine' .. 'craft.wiki/w/Peony',
        image = 'Peony.png'
    },
    ['minecraft:petrified_oak_slab'] = {
        mod = 'Minecraft',
        name = 'Petrified Oak Slab',
        url = 'https://mine' .. 'craft.wiki/w/Petrified_Oak_Slab',
        image = 'Petrified Oak Slab.png'
    },
    ['minecraft:phantom_membrane'] = {
        mod = 'Minecraft',
        name = 'Phantom Membrane',
        url = 'https://mine' .. 'craft.wiki/w/Phantom_Membrane',
        image = 'Phantom Membrane.png'
    },
    ['minecraft:phantom_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Phantom Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Phantom_Spawn_Egg',
        image = 'Phantom Spawn Egg.png'
    },
    ['minecraft:pig_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Pig Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Pig_Spawn_Egg',
        image = 'Pig Spawn Egg.png'
    },
    ['minecraft:piglin_banner_pattern'] = {
        mod = 'Minecraft',
        name = 'Snout Banner Pattern',
        url = 'https://mine' .. 'craft.wiki/w/Snout_Banner_Pattern',
        image = 'Snout Banner Pattern.png'
    },
    ['minecraft:piglin_brute_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Piglin Brute Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Piglin_Brute_Spawn_Egg',
        image = 'Piglin Brute Spawn Egg.png'
    },
    ['minecraft:piglin_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Piglin Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Piglin_Spawn_Egg',
        image = 'Piglin Spawn Egg.png'
    },
    ['minecraft:pillager_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Pillager Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Pillager_Spawn_Egg',
        image = 'Pillager Spawn Egg.png'
    },
    ['minecraft:pink_banner'] = {
        mod = 'Minecraft',
        name = 'Pink Banner',
        url = 'https://mine' .. 'craft.wiki/w/Pink_Banner',
        image = 'Pink Banner.png'
    },
    ['minecraft:pink_bed'] = {
        mod = 'Minecraft',
        name = 'Pink Bed',
        url = 'https://mine' .. 'craft.wiki/w/Pink_Bed',
        image = 'Pink Bed.png'
    },
    ['minecraft:pink_candle'] = {
        mod = 'Minecraft',
        name = 'Pink Candle',
        url = 'https://mine' .. 'craft.wiki/w/Pink_Candle',
        image = 'Pink Candle.png'
    },
    ['minecraft:pink_carpet'] = {
        mod = 'Minecraft',
        name = 'Pink Carpet',
        url = 'https://mine' .. 'craft.wiki/w/Pink_Carpet',
        image = 'Pink Carpet.png'
    },
    ['minecraft:pink_concrete'] = {
        mod = 'Minecraft',
        name = 'Pink Concrete',
        url = 'https://mine' .. 'craft.wiki/w/Pink_Concrete',
        image = 'Pink Concrete.png'
    },
    ['minecraft:pink_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'Pink Concrete Powder',
        url = 'https://mine' .. 'craft.wiki/w/Pink_Concrete_Powder',
        image = 'Pink Concrete Powder.png'
    },
    ['minecraft:pink_dye'] = {
        mod = 'Minecraft',
        name = 'Pink Dye',
        url = 'https://mine' .. 'craft.wiki/w/Pink_Dye',
        image = 'Pink Dye.png'
    },
    ['minecraft:pink_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'Pink Glazed Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Pink_Glazed_Terracotta',
        image = 'Pink Glazed Terracotta.png'
    },
    ['minecraft:pink_shulker_box'] = {
        mod = 'Minecraft',
        name = 'Pink Shulker Box',
        url = 'https://mine' .. 'craft.wiki/w/Pink_Shulker_Box',
        image = 'Pink Shulker Box.png'
    },
    ['minecraft:pink_stained_glass'] = {
        mod = 'Minecraft',
        name = 'Pink Stained Glass',
        url = 'https://mine' .. 'craft.wiki/w/Pink_Stained_Glass',
        image = 'Pink Stained Glass.png'
    },
    ['minecraft:pink_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'Pink Stained Glass Pane',
        url = 'https://mine' .. 'craft.wiki/w/Pink_Stained_Glass_Pane',
        image = 'Pink Stained Glass Pane.png'
    },
    ['minecraft:pink_terracotta'] = {
        mod = 'Minecraft',
        name = 'Pink Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Pink_Terracotta',
        image = 'Pink Terracotta.png'
    },
    ['minecraft:pink_tulip'] = {
        mod = 'Minecraft',
        name = 'Pink Tulip',
        url = 'https://mine' .. 'craft.wiki/w/Pink_Tulip',
        image = 'Pink Tulip.png'
    },
    ['minecraft:pink_wool'] = {
        mod = 'Minecraft',
        name = 'Pink Wool',
        url = 'https://mine' .. 'craft.wiki/w/Pink_Wool',
        image = 'Pink Wool.png'
    },
    ['minecraft:piston'] = {
        mod = 'Minecraft',
        name = 'Piston',
        url = 'https://mine' .. 'craft.wiki/w/Piston',
        image = 'Piston.png'
    },
    ['minecraft:player_head'] = {
        mod = 'Minecraft',
        name = 'Player Head',
        url = 'https://mine' .. 'craft.wiki/w/Player_Head',
        image = 'Player Head.png'
    },
    ['minecraft:podzol'] = {
        mod = 'Minecraft',
        name = 'Podzol',
        url = 'https://mine' .. 'craft.wiki/w/Podzol',
        image = 'Podzol.png'
    },
    ['minecraft:pointed_dripstone'] = {
        mod = 'Minecraft',
        name = 'Pointed Dripstone',
        url = 'https://mine' .. 'craft.wiki/w/Pointed_Dripstone',
        image = 'Pointed Dripstone.png'
    },
    ['minecraft:poisonous_potato'] = {
        mod = 'Minecraft',
        name = 'Poisonous Potato',
        food = {
            hunger = 2,
            saturation = 1.2
        },
        url = 'https://mine' .. 'craft.wiki/w/Poisonous_Potato',
        image = 'Poisonous Potato.png'
    },
    ['minecraft:polar_bear_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Polar Bear Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Polar_Bear_Spawn_Egg',
        image = 'Polar Bear Spawn Egg.png'
    },
    ['minecraft:polished_andesite'] = {
        mod = 'Minecraft',
        name = 'Polished Andesite',
        url = 'https://mine' .. 'craft.wiki/w/Polished_Andesite',
        image = 'Polished Andesite.png'
    },
    ['minecraft:polished_andesite_slab'] = {
        mod = 'Minecraft',
        name = 'Polished Andesite Slab',
        url = 'https://mine' .. 'craft.wiki/w/Polished_Andesite_Slab',
        image = 'Polished Andesite Slab.png'
    },
    ['minecraft:polished_andesite_stairs'] = {
        mod = 'Minecraft',
        name = 'Polished Andesite Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Polished_Andesite_Stairs',
        image = 'Polished Andesite Stairs.png'
    },
    ['minecraft:polished_basalt'] = {
        mod = 'Minecraft',
        name = 'Polished Basalt',
        url = 'https://mine' .. 'craft.wiki/w/Polished_Basalt',
        image = 'Polished Basalt.png'
    },
    ['minecraft:polished_blackstone'] = {
        mod = 'Minecraft',
        name = 'Polished Blackstone',
        url = 'https://mine' .. 'craft.wiki/w/Polished_Blackstone',
        image = 'Polished Blackstone.png'
    },
    ['minecraft:polished_blackstone_brick_slab'] = {
        mod = 'Minecraft',
        name = 'Polished Blackstone Brick Slab',
        url = 'https://mine' .. 'craft.wiki/w/Polished_Blackstone_Brick_Slab',
        image = 'Polished Blackstone Brick Slab.png'
    },
    ['minecraft:polished_blackstone_brick_stairs'] = {
        mod = 'Minecraft',
        name = 'Polished Blackstone Brick Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Polished_Blackstone_Brick_Stairs',
        image = 'Polished Blackstone Brick Stairs.png'
    },
    ['minecraft:polished_blackstone_brick_wall'] = {
        mod = 'Minecraft',
        name = 'Polished Blackstone Brick Wall',
        url = 'https://mine' .. 'craft.wiki/w/Polished_Blackstone_Brick_Wall',
        image = 'Polished Blackstone Brick Wall.png'
    },
    ['minecraft:polished_blackstone_bricks'] = {
        mod = 'Minecraft',
        name = 'Polished Blackstone Bricks',
        url = 'https://mine' .. 'craft.wiki/w/Polished_Blackstone_Bricks',
        image = 'Polished Blackstone Bricks.png'
    },
    ['minecraft:polished_blackstone_button'] = {
        mod = 'Minecraft',
        name = 'Polished Blackstone Button',
        url = 'https://mine' .. 'craft.wiki/w/Polished_Blackstone_Button',
        image = 'Polished Blackstone Button.png'
    },
    ['minecraft:polished_blackstone_pressure_plate'] = {
        mod = 'Minecraft',
        name = 'Polished Blackstone Pressure Plate',
        url = 'https://mine' .. 'craft.wiki/w/Polished_Blackstone_Pressure_Plate',
        image = 'Polished Blackstone Pressure Plate.png'
    },
    ['minecraft:polished_blackstone_slab'] = {
        mod = 'Minecraft',
        name = 'Polished Blackstone Slab',
        url = 'https://mine' .. 'craft.wiki/w/Polished_Blackstone_Slab',
        image = 'Polished Blackstone Slab.png'
    },
    ['minecraft:polished_blackstone_stairs'] = {
        mod = 'Minecraft',
        name = 'Polished Blackstone Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Polished_Blackstone_Stairs',
        image = 'Polished Blackstone Stairs.png'
    },
    ['minecraft:polished_blackstone_wall'] = {
        mod = 'Minecraft',
        name = 'Polished Blackstone Wall',
        url = 'https://mine' .. 'craft.wiki/w/Polished_Blackstone_Wall',
        image = 'Polished Blackstone Wall.png'
    },
    ['minecraft:polished_deepslate'] = {
        mod = 'Minecraft',
        name = 'Polished Deepslate',
        url = 'https://mine' .. 'craft.wiki/w/Polished_Deepslate',
        image = 'Polished Deepslate.png'
    },
    ['minecraft:polished_deepslate_slab'] = {
        mod = 'Minecraft',
        name = 'Polished Deepslate Slab',
        url = 'https://mine' .. 'craft.wiki/w/Polished_Deepslate_Slab',
        image = 'Polished Deepslate Slab.png'
    },
    ['minecraft:polished_deepslate_stairs'] = {
        mod = 'Minecraft',
        name = 'Polished Deepslate Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Polished_Deepslate_Stairs',
        image = 'Polished Deepslate Stairs.png'
    },
    ['minecraft:polished_deepslate_wall'] = {
        mod = 'Minecraft',
        name = 'Polished Deepslate Wall',
        url = 'https://mine' .. 'craft.wiki/w/Polished_Deepslate_Wall',
        image = 'Polished Deepslate Wall.png'
    },
    ['minecraft:polished_diorite'] = {
        mod = 'Minecraft',
        name = 'Polished Diorite',
        url = 'https://mine' .. 'craft.wiki/w/Polished_Diorite',
        image = 'Polished Diorite.png'
    },
    ['minecraft:polished_diorite_slab'] = {
        mod = 'Minecraft',
        name = 'Polished Diorite Slab',
        url = 'https://mine' .. 'craft.wiki/w/Polished_Diorite_Slab',
        image = 'Polished Diorite Slab.png'
    },
    ['minecraft:polished_diorite_stairs'] = {
        mod = 'Minecraft',
        name = 'Polished Diorite Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Polished_Diorite_Stairs',
        image = 'Polished Diorite Stairs.png'
    },
    ['minecraft:polished_granite'] = {
        mod = 'Minecraft',
        name = 'Polished Granite',
        url = 'https://mine' .. 'craft.wiki/w/Polished_Granite',
        image = 'Polished Granite.png'
    },
    ['minecraft:polished_granite_slab'] = {
        mod = 'Minecraft',
        name = 'Polished Granite Slab',
        url = 'https://mine' .. 'craft.wiki/w/Polished_Granite_Slab',
        image = 'Polished Granite Slab.png'
    },
    ['minecraft:polished_granite_stairs'] = {
        mod = 'Minecraft',
        name = 'Polished Granite Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Polished_Granite_Stairs',
        image = 'Polished Granite Stairs.png'
    },
    ['minecraft:popped_chorus_fruit'] = {
        mod = 'Minecraft',
        name = 'Popped Chorus Fruit',
        url = 'https://mine' .. 'craft.wiki/w/Popped_Chorus_Fruit',
        image = 'Popped Chorus Fruit.png'
    },
    ['minecraft:poppy'] = {
        mod = 'Minecraft',
        name = 'Poppy',
        url = 'https://mine' .. 'craft.wiki/w/Poppy',
        image = 'Poppy.png'
    },
    ['minecraft:porkchop'] = {
        mod = 'Minecraft',
        name = 'Raw Porkchop',
        food = {
            hunger = 3,
            saturation = 0.6
        },
        url = 'https://mine' .. 'craft.wiki/w/Raw_Porkchop',
        image = 'Raw Porkchop.png'
    },
    ['minecraft:potato'] = {
        mod = 'Minecraft',
        name = 'Potato',
        food = {
            hunger = 1,
            saturation = 0.6
        },
        url = 'https://mine' .. 'craft.wiki/w/Potato',
        image = 'Potato.png'
    },
    ['minecraft:potion'] = {
        mod = 'Minecraft',
        name = 'Potion',
        url = 'https://mine' .. 'craft.wiki/w/Potion',
        image = 'Potion.png'
    },
    ['minecraft:powder_snow_bucket'] = {
        mod = 'Minecraft',
        name = 'Powder Snow Bucket',
        url = 'https://mine' .. 'craft.wiki/w/Powder_Snow_Bucket',
        image = 'Powder Snow Bucket.png'
    },
    ['minecraft:powered_rail'] = {
        mod = 'Minecraft',
        name = 'Powered Rail',
        url = 'https://mine' .. 'craft.wiki/w/Powered_Rail',
        image = 'Powered Rail.png'
    },
    ['minecraft:prismarine'] = {
        mod = 'Minecraft',
        name = 'Prismarine',
        url = 'https://mine' .. 'craft.wiki/w/Prismarine',
        image = 'Prismarine.png'
    },
    ['minecraft:prismarine_brick_slab'] = {
        mod = 'Minecraft',
        name = 'Prismarine Brick Slab',
        url = 'https://mine' .. 'craft.wiki/w/Prismarine_Brick_Slab',
        image = 'Prismarine Brick Slab.png'
    },
    ['minecraft:prismarine_brick_stairs'] = {
        mod = 'Minecraft',
        name = 'Prismarine Brick Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Prismarine_Brick_Stairs',
        image = 'Prismarine Brick Stairs.png'
    },
    ['minecraft:prismarine_bricks'] = {
        mod = 'Minecraft',
        name = 'Prismarine Bricks',
        url = 'https://mine' .. 'craft.wiki/w/Prismarine_Bricks',
        image = 'Prismarine Bricks.png'
    },
    ['minecraft:prismarine_crystals'] = {
        mod = 'Minecraft',
        name = 'Prismarine Crystals',
        url = 'https://mine' .. 'craft.wiki/w/Prismarine_Crystals',
        image = 'Prismarine Crystals.png'
    },
    ['minecraft:prismarine_shard'] = {
        mod = 'Minecraft',
        name = 'Prismarine Shard',
        url = 'https://mine' .. 'craft.wiki/w/Prismarine_Shard',
        image = 'Prismarine Shard.png'
    },
    ['minecraft:prismarine_slab'] = {
        mod = 'Minecraft',
        name = 'Prismarine Slab',
        url = 'https://mine' .. 'craft.wiki/w/Prismarine_Slab',
        image = 'Prismarine Slab.png'
    },
    ['minecraft:prismarine_stairs'] = {
        mod = 'Minecraft',
        name = 'Prismarine Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Prismarine_Stairs',
        image = 'Prismarine Stairs.png'
    },
    ['minecraft:prismarine_wall'] = {
        mod = 'Minecraft',
        name = 'Prismarine Wall',
        url = 'https://mine' .. 'craft.wiki/w/Prismarine_Wall',
        image = 'Prismarine Wall.png'
    },
    ['minecraft:pufferfish'] = {
        mod = 'Minecraft',
        name = 'Pufferfish',
        food = {
            hunger = 1,
            saturation = 0.2
        },
        url = 'https://mine' .. 'craft.wiki/w/Pufferfish_(item)',
        image = 'Pufferfish.png'
    },
    ['minecraft:pufferfish_bucket'] = {
        mod = 'Minecraft',
        name = 'Bucket of Pufferfish',
        url = 'https://mine' .. 'craft.wiki/w/Bucket_of_Pufferfish',
        image = 'Bucket of Pufferfish.png'
    },
    ['minecraft:pufferfish_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Pufferfish Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Pufferfish_Spawn_Egg',
        image = 'Pufferfish Spawn Egg.png'
    },
    ['minecraft:pumpkin'] = {
        mod = 'Minecraft',
        name = 'Pumpkin',
        url = 'https://mine' .. 'craft.wiki/w/Pumpkin',
        image = 'Pumpkin.png'
    },
    ['minecraft:pumpkin_pie'] = {
        mod = 'Minecraft',
        name = 'Pumpkin Pie',
        url = 'https://mine' .. 'craft.wiki/w/Pumpkin_Pie',
        image = 'Pumpkin Pie.png'
    },
    ['minecraft:pumpkin_seeds'] = {
        mod = 'Minecraft',
        name = 'Pumpkin Seeds',
        url = 'https://mine' .. 'craft.wiki/w/Pumpkin_Seeds',
        image = 'Pumpkin Seeds.png'
    },
    ['minecraft:purple_banner'] = {
        mod = 'Minecraft',
        name = 'Purple Banner',
        url = 'https://mine' .. 'craft.wiki/w/Purple_Banner',
        image = 'Purple Banner.png'
    },
    ['minecraft:purple_bed'] = {
        mod = 'Minecraft',
        name = 'Purple Bed',
        url = 'https://mine' .. 'craft.wiki/w/Purple_Bed',
        image = 'Purple Bed.png'
    },
    ['minecraft:purple_candle'] = {
        mod = 'Minecraft',
        name = 'Purple Candle',
        url = 'https://mine' .. 'craft.wiki/w/Purple_Candle',
        image = 'Purple Candle.png'
    },
    ['minecraft:purple_carpet'] = {
        mod = 'Minecraft',
        name = 'Purple Carpet',
        url = 'https://mine' .. 'craft.wiki/w/Purple_Carpet',
        image = 'Purple Carpet.png'
    },
    ['minecraft:purple_concrete'] = {
        mod = 'Minecraft',
        name = 'Purple Concrete',
        url = 'https://mine' .. 'craft.wiki/w/Purple_Concrete',
        image = 'Purple Concrete.png'
    },
    ['minecraft:purple_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'Purple Concrete Powder',
        url = 'https://mine' .. 'craft.wiki/w/Purple_Concrete_Powder',
        image = 'Purple Concrete Powder.png'
    },
    ['minecraft:purple_dye'] = {
        mod = 'Minecraft',
        name = 'Purple Dye',
        url = 'https://mine' .. 'craft.wiki/w/Purple_Dye',
        image = 'Purple Dye.png'
    },
    ['minecraft:purple_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'Purple Glazed Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Purple_Glazed_Terracotta',
        image = 'Purple Glazed Terracotta.png'
    },
    ['minecraft:purple_shulker_box'] = {
        mod = 'Minecraft',
        name = 'Purple Shulker Box',
        url = 'https://mine' .. 'craft.wiki/w/Purple_Shulker_Box',
        image = 'Purple Shulker Box.png'
    },
    ['minecraft:purple_stained_glass'] = {
        mod = 'Minecraft',
        name = 'Purple Stained Glass',
        url = 'https://mine' .. 'craft.wiki/w/Purple_Stained_Glass',
        image = 'Purple Stained Glass.png'
    },
    ['minecraft:purple_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'Purple Stained Glass Pane',
        url = 'https://mine' .. 'craft.wiki/w/Purple_Stained_Glass_Pane',
        image = 'Purple Stained Glass Pane.png'
    },
    ['minecraft:purple_terracotta'] = {
        mod = 'Minecraft',
        name = 'Purple Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Purple_Terracotta',
        image = 'Purple Terracotta.png'
    },
    ['minecraft:purple_wool'] = {
        mod = 'Minecraft',
        name = 'Purple Wool',
        url = 'https://mine' .. 'craft.wiki/w/Purple_Wool',
        image = 'Purple Wool.png'
    },
    ['minecraft:purpur_block'] = {
        mod = 'Minecraft',
        name = 'Purpur Block',
        url = 'https://mine' .. 'craft.wiki/w/Purpur_Block',
        image = 'Purpur Block.png'
    },
    ['minecraft:purpur_pillar'] = {
        mod = 'Minecraft',
        name = 'Purpur Pillar',
        url = 'https://mine' .. 'craft.wiki/w/Purpur_Pillar',
        image = 'Purpur Pillar.png'
    },
    ['minecraft:purpur_slab'] = {
        mod = 'Minecraft',
        name = 'Purpur Slab',
        url = 'https://mine' .. 'craft.wiki/w/Purpur_Slab',
        image = 'Purpur Slab.png'
    },
    ['minecraft:purpur_stairs'] = {
        mod = 'Minecraft',
        name = 'Purpur Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Purpur_Stairs',
        image = 'Purpur Stairs.png'
    },
    ['minecraft:quartz'] = {
        mod = 'Minecraft',
        name = 'Nether Quartz',
        url = 'https://mine' .. 'craft.wiki/w/Nether_Quartz',
        image = 'Nether Quartz.png'
    },
    ['minecraft:quartz_block'] = {
        mod = 'Minecraft',
        name = 'Block of Quartz',
        url = 'https://mine' .. 'craft.wiki/w/Block_of_Quartz',
        image = 'Block of Quartz.png'
    },
    ['minecraft:quartz_bricks'] = {
        mod = 'Minecraft',
        name = 'Quartz Bricks',
        url = 'https://mine' .. 'craft.wiki/w/Quartz_Bricks',
        image = 'Quartz Bricks.png'
    },
    ['minecraft:quartz_pillar'] = {
        mod = 'Minecraft',
        name = 'Quartz Pillar',
        url = 'https://mine' .. 'craft.wiki/w/Quartz_Pillar',
        image = 'Quartz Pillar.png'
    },
    ['minecraft:quartz_slab'] = {
        mod = 'Minecraft',
        name = 'Quartz Slab',
        url = 'https://mine' .. 'craft.wiki/w/Quartz_Slab',
        image = 'Quartz Slab.png'
    },
    ['minecraft:quartz_stairs'] = {
        mod = 'Minecraft',
        name = 'Quartz Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Quartz_Stairs',
        image = 'Quartz Stairs.png'
    },
    ['minecraft:rabbit'] = {
        mod = 'Minecraft',
        name = 'Raw Rabbit',
        food = {
            hunger = 3,
            saturation = 1.8
        },
        url = 'https://mine' .. 'craft.wiki/w/Raw_Rabbit',
        image = 'Raw Rabbit.png'
    },
    ['minecraft:rabbit_foot'] = {
        mod = 'Minecraft',
        name = 'Rabbit\'s Foot',
        url = 'https://mine' .. 'craft.wiki/w/Rabbit\'s_Foot',
        image = 'Rabbit\'s Foot.png'
    },
    ['minecraft:rabbit_hide'] = {
        mod = 'Minecraft',
        name = 'Rabbit Hide',
        url = 'https://mine' .. 'craft.wiki/w/Rabbit_Hide',
        image = 'Rabbit Hide.png'
    },
    ['minecraft:rabbit_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Rabbit Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Rabbit_Spawn_Egg',
        image = 'Rabbit Spawn Egg.png'
    },
    ['minecraft:rabbit_stew'] = {
        mod = 'Minecraft',
        name = 'Rabbit Stew',
        food = {
            hunger = 10,
            saturation = 12
        },
        url = 'https://mine' .. 'craft.wiki/w/Rabbit_Stew',
        image = 'Rabbit Stew.png'
    },
    ['minecraft:rail'] = {
        mod = 'Minecraft',
        name = 'Rail',
        url = 'https://mine' .. 'craft.wiki/w/Rail',
        image = 'Rail.png'
    },
    ['minecraft:ravager_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Ravager Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Ravager_Spawn_Egg',
        image = 'Ravager Spawn Egg.png'
    },
    ['minecraft:raw_copper'] = {
        mod = 'Minecraft',
        name = 'Raw Copper',
        url = 'https://mine' .. 'craft.wiki/w/Raw_Copper',
        image = 'Raw Copper.png'
    },
    ['minecraft:raw_copper_block'] = {
        mod = 'Minecraft',
        name = 'Block of Raw Copper',
        url = 'https://mine' .. 'craft.wiki/w/Block_of_Raw_Copper',
        image = 'Block of Raw Copper.png'
    },
    ['minecraft:raw_gold'] = {
        mod = 'Minecraft',
        name = 'Raw Gold',
        url = 'https://mine' .. 'craft.wiki/w/Raw_Gold',
        image = 'Raw Gold.png'
    },
    ['minecraft:raw_gold_block'] = {
        mod = 'Minecraft',
        name = 'Block of Raw Gold',
        url = 'https://mine' .. 'craft.wiki/w/Block_of_Raw_Gold',
        image = 'Block of Raw Gold.png'
    },
    ['minecraft:raw_iron'] = {
        mod = 'Minecraft',
        name = 'Raw Iron',
        url = 'https://mine' .. 'craft.wiki/w/Raw_Iron',
        image = 'Raw Iron.png'
    },
    ['minecraft:raw_iron_block'] = {
        mod = 'Minecraft',
        name = 'Block of Raw Iron',
        url = 'https://mine' .. 'craft.wiki/w/Block_of_Raw_Iron',
        image = 'Block of Raw Iron.png'
    },
    ['minecraft:red_banner'] = {
        mod = 'Minecraft',
        name = 'Red Banner',
        url = 'https://mine' .. 'craft.wiki/w/Red_Banner',
        image = 'Red Banner.png'
    },
    ['minecraft:red_bed'] = {
        mod = 'Minecraft',
        name = 'Red Bed',
        url = 'https://mine' .. 'craft.wiki/w/Red_Bed',
        image = 'Red Bed.png'
    },
    ['minecraft:red_candle'] = {
        mod = 'Minecraft',
        name = 'Red Candle',
        url = 'https://mine' .. 'craft.wiki/w/Red_Candle',
        image = 'Red Candle.png'
    },
    ['minecraft:red_carpet'] = {
        mod = 'Minecraft',
        name = 'Red Carpet',
        url = 'https://mine' .. 'craft.wiki/w/Red_Carpet',
        image = 'Red Carpet.png'
    },
    ['minecraft:red_concrete'] = {
        mod = 'Minecraft',
        name = 'Red Concrete',
        url = 'https://mine' .. 'craft.wiki/w/Red_Concrete',
        image = 'Red Concrete.png'
    },
    ['minecraft:red_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'Red Concrete Powder',
        url = 'https://mine' .. 'craft.wiki/w/Red_Concrete_Powder',
        image = 'Red Concrete Powder.png'
    },
    ['minecraft:red_dye'] = {
        mod = 'Minecraft',
        name = 'Red Dye',
        url = 'https://mine' .. 'craft.wiki/w/Red_Dye',
        image = 'Red Dye.png'
    },
    ['minecraft:red_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'Red Glazed Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Red_Glazed_Terracotta',
        image = 'Red Glazed Terracotta.png'
    },
    ['minecraft:red_mushroom'] = {
        mod = 'Minecraft',
        name = 'Red Mushroom',
        url = 'https://mine' .. 'craft.wiki/w/Red_Mushroom',
        image = 'Red Mushroom.png'
    },
    ['minecraft:red_mushroom_block'] = {
        mod = 'Minecraft',
        name = 'Red Mushroom Block',
        url = 'https://mine' .. 'craft.wiki/w/Red_Mushroom_Block',
        image = 'Red Mushroom Block.png'
    },
    ['minecraft:red_nether_brick_slab'] = {
        mod = 'Minecraft',
        name = 'Red Nether Brick Slab',
        url = 'https://mine' .. 'craft.wiki/w/Red_Nether_Brick_Slab',
        image = 'Red Nether Brick Slab.png'
    },
    ['minecraft:red_nether_brick_stairs'] = {
        mod = 'Minecraft',
        name = 'Red Nether Brick Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Red_Nether_Brick_Stairs',
        image = 'Red Nether Brick Stairs.png'
    },
    ['minecraft:red_nether_brick_wall'] = {
        mod = 'Minecraft',
        name = 'Red Nether Brick Wall',
        url = 'https://mine' .. 'craft.wiki/w/Red_Nether_Brick_Wall',
        image = 'Red Nether Brick Wall.png'
    },
    ['minecraft:red_nether_bricks'] = {
        mod = 'Minecraft',
        name = 'Red Nether Bricks',
        url = 'https://mine' .. 'craft.wiki/w/Red_Nether_Bricks',
        image = 'Red Nether Bricks.png'
    },
    ['minecraft:red_sand'] = {
        mod = 'Minecraft',
        name = 'Red Sand',
        url = 'https://mine' .. 'craft.wiki/w/Red_Sand',
        image = 'Red Sand.png'
    },
    ['minecraft:red_sandstone'] = {
        mod = 'Minecraft',
        name = 'Red Sandstone',
        url = 'https://mine' .. 'craft.wiki/w/Red_Sandstone',
        image = 'Red Sandstone.png'
    },
    ['minecraft:red_sandstone_slab'] = {
        mod = 'Minecraft',
        name = 'Red Sandstone Slab',
        url = 'https://mine' .. 'craft.wiki/w/Red_Sandstone_Slab',
        image = 'Red Sandstone Slab.png'
    },
    ['minecraft:red_sandstone_stairs'] = {
        mod = 'Minecraft',
        name = 'Red Sandstone Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Red_Sandstone_Stairs',
        image = 'Red Sandstone Stairs.png'
    },
    ['minecraft:red_sandstone_wall'] = {
        mod = 'Minecraft',
        name = 'Red Sandstone Wall',
        url = 'https://mine' .. 'craft.wiki/w/Red_Sandstone_Wall',
        image = 'Red Sandstone Wall.png'
    },
    ['minecraft:red_shulker_box'] = {
        mod = 'Minecraft',
        name = 'Red Shulker Box',
        url = 'https://mine' .. 'craft.wiki/w/Red_Shulker_Box',
        image = 'Red Shulker Box.png'
    },
    ['minecraft:red_stained_glass'] = {
        mod = 'Minecraft',
        name = 'Red Stained Glass',
        url = 'https://mine' .. 'craft.wiki/w/Red_Stained_Glass',
        image = 'Red Stained Glass.png'
    },
    ['minecraft:red_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'Red Stained Glass Pane',
        url = 'https://mine' .. 'craft.wiki/w/Red_Stained_Glass_Pane',
        image = 'Red Stained Glass Pane.png'
    },
    ['minecraft:red_terracotta'] = {
        mod = 'Minecraft',
        name = 'Red Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Red_Terracotta',
        image = 'Red Terracotta.png'
    },
    ['minecraft:red_tulip'] = {
        mod = 'Minecraft',
        name = 'Red Tulip',
        url = 'https://mine' .. 'craft.wiki/w/Red_Tulip',
        image = 'Red Tulip.png'
    },
    ['minecraft:red_wool'] = {
        mod = 'Minecraft',
        name = 'Red Wool',
        url = 'https://mine' .. 'craft.wiki/w/Red_Wool',
        image = 'Red Wool.png'
    },
    ['minecraft:redstone'] = {
        mod = 'Minecraft',
        name = 'Redstone Dust',
        url = 'https://mine' .. 'craft.wiki/w/Redstone_Dust',
        image = 'Redstone Dust.png'
    },
    ['minecraft:redstone_block'] = {
        mod = 'Minecraft',
        name = 'Block of Redstone',
        url = 'https://mine' .. 'craft.wiki/w/Block_of_Redstone',
        image = 'Block of Redstone.png'
    },
    ['minecraft:redstone_lamp'] = {
        mod = 'Minecraft',
        name = 'Redstone Lamp',
        url = 'https://mine' .. 'craft.wiki/w/Redstone_Lamp',
        image = 'Redstone Lamp.png'
    },
    ['minecraft:redstone_ore'] = {
        mod = 'Minecraft',
        name = 'Redstone Ore',
        url = 'https://mine' .. 'craft.wiki/w/Redstone_Ore',
        image = 'Redstone Ore.png'
    },
    ['minecraft:redstone_torch'] = {
        mod = 'Minecraft',
        name = 'Redstone Torch',
        url = 'https://mine' .. 'craft.wiki/w/Redstone_Torch',
        image = 'Redstone Torch.png'
    },
    ['minecraft:repeater'] = {
        mod = 'Minecraft',
        name = 'Redstone Repeater',
        url = 'https://mine' .. 'craft.wiki/w/Redstone_Repeater',
        image = 'Redstone Repeater.png'
    },
    ['minecraft:repeating_command_block'] = {
        mod = 'Minecraft',
        name = 'Repeating Command Block',
        url = 'https://mine' .. 'craft.wiki/w/Repeating_Command_Block',
        image = 'Repeating Command Block.png'
    },
    ['minecraft:respawn_anchor'] = {
        mod = 'Minecraft',
        name = 'Respawn Anchor',
        url = 'https://mine' .. 'craft.wiki/w/Respawn_Anchor',
        image = 'Respawn Anchor.png'
    },
    ['minecraft:rooted_dirt'] = {
        mod = 'Minecraft',
        name = 'Rooted Dirt',
        url = 'https://mine' .. 'craft.wiki/w/Rooted_Dirt',
        image = 'Rooted Dirt.png'
    },
    ['minecraft:rose_bush'] = {
        mod = 'Minecraft',
        name = 'Rose Bush',
        url = 'https://mine' .. 'craft.wiki/w/Rose_Bush',
        image = 'Rose Bush.png'
    },
    ['minecraft:rotten_flesh'] = {
        mod = 'Minecraft',
        name = 'Rotten Flesh',
        food = {
            hunger = 4,
            saturation = 0.8
        },
        rotten = true,
        url = 'https://mine' .. 'craft.wiki/w/Rotten_Flesh',
        image = 'Rotten Flesh.png',
        shiftt = 'Can be smelted into leather.'
    },
    ['minecraft:saddle'] = {
        mod = 'Minecraft',
        name = 'Saddle',
        url = 'https://mine' .. 'craft.wiki/w/Saddle',
        image = 'Saddle.png'
    },
    ['minecraft:salmon'] = {
        mod = 'Minecraft',
        name = 'Raw Salmon',
        food = {
            hunger = 2,
            saturation = 0.2
        },
        url = 'https://mine' .. 'craft.wiki/w/Raw_Salmon',
        image = 'Raw Salmon.png'
    },
    ['minecraft:salmon_bucket'] = {
        mod = 'Minecraft',
        name = 'Bucket of Salmon',
        url = 'https://mine' .. 'craft.wiki/w/Bucket_of_Salmon',
        image = 'Bucket of Salmon.png'
    },
    ['minecraft:salmon_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Salmon Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Salmon_Spawn_Egg',
        image = 'Salmon Spawn Egg.png'
    },
    ['minecraft:sand'] = {
        mod = 'Minecraft',
        name = 'Sand',
        url = 'https://mine' .. 'craft.wiki/w/Sand',
        image = 'Sand.png'
    },
    ['minecraft:sandstone'] = {
        mod = 'Minecraft',
        name = 'Sandstone',
        url = 'https://mine' .. 'craft.wiki/w/Sandstone',
        image = 'Sandstone.png'
    },
    ['minecraft:sandstone_slab'] = {
        mod = 'Minecraft',
        name = 'Sandstone Slab',
        url = 'https://mine' .. 'craft.wiki/w/Sandstone_Slab',
        image = 'Sandstone Slab.png'
    },
    ['minecraft:sandstone_stairs'] = {
        mod = 'Minecraft',
        name = 'Sandstone Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Sandstone_Stairs',
        image = 'Sandstone Stairs.png'
    },
    ['minecraft:sandstone_wall'] = {
        mod = 'Minecraft',
        name = 'Sandstone Wall',
        url = 'https://mine' .. 'craft.wiki/w/Sandstone_Wall',
        image = 'Sandstone Wall.png'
    },
    ['minecraft:scaffolding'] = {
        mod = 'Minecraft',
        name = 'Scaffolding',
        url = 'https://mine' .. 'craft.wiki/w/Scaffolding',
        image = 'Scaffolding.png'
    },
    ['minecraft:sculk_sensor'] = {
        mod = 'Minecraft',
        name = 'Sculk Sensor',
        url = 'https://mine' .. 'craft.wiki/w/Sculk_Sensor',
        image = 'Sculk Sensor.png'
    },
    ['minecraft:scute'] = {
        mod = 'Minecraft',
        name = 'Scute',
        url = 'https://mine' .. 'craft.wiki/w/Scute',
        image = 'Scute.png'
    },
    ['minecraft:sea_lantern'] = {
        mod = 'Minecraft',
        name = 'Sea Lantern',
        url = 'https://mine' .. 'craft.wiki/w/Sea_Lantern',
        image = 'Sea Lantern.png'
    },
    ['minecraft:sea_pickle'] = {
        mod = 'Minecraft',
        name = 'Sea Pickle',
        url = 'https://mine' .. 'craft.wiki/w/Sea_Pickle',
        image = 'Sea Pickle.png'
    },
    ['minecraft:seagrass'] = {
        mod = 'Minecraft',
        name = 'Seagrass',
        url = 'https://mine' .. 'craft.wiki/w/Seagrass',
        image = 'Seagrass.png'
    },
    ['minecraft:shears'] = {
        mod = 'Minecraft',
        name = 'Shears',
        url = 'https://mine' .. 'craft.wiki/w/Shears',
        image = 'Shears.png'
    },
    ['minecraft:sheep_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Sheep Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Sheep_Spawn_Egg',
        image = 'Sheep Spawn Egg.png'
    },
    ['minecraft:shield'] = {
        mod = 'Minecraft',
        name = 'Shield',
        url = 'https://mine' .. 'craft.wiki/w/Shield',
        image = 'Shield.png'
    },
    ['minecraft:shroomlight'] = {
        mod = 'Minecraft',
        name = 'Shroomlight',
        url = 'https://mine' .. 'craft.wiki/w/Shroomlight',
        image = 'Shroomlight.png'
    },
    ['minecraft:shulker_box'] = {
        mod = 'Minecraft',
        name = 'Shulker Box',
        url = 'https://mine' .. 'craft.wiki/w/Shulker_Box',
        image = 'Shulker Box.png'
    },
    ['minecraft:shulker_shell'] = {
        mod = 'Minecraft',
        name = 'Shulker Shell',
        url = 'https://mine' .. 'craft.wiki/w/Shulker_Shell',
        image = 'Shulker Shell.png'
    },
    ['minecraft:shulker_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Shulker Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Shulker_Spawn_Egg',
        image = 'Shulker Spawn Egg.png'
    },
    ['minecraft:silverfish_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Silverfish Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Silverfish_Spawn_Egg',
        image = 'Silverfish Spawn Egg.png'
    },
    ['minecraft:skeleton_horse_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Skeleton Horse Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Skeleton_Horse_Spawn_Egg',
        image = 'Skeleton Horse Spawn Egg.png'
    },
    ['minecraft:skeleton_skull'] = {
        mod = 'Minecraft',
        name = 'Skeleton Skull',
        url = 'https://mine' .. 'craft.wiki/w/Skeleton_Skull',
        image = 'Skeleton Skull.png'
    },
    ['minecraft:skeleton_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Skeleton Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Skeleton_Spawn_Egg',
        image = 'Skeleton Spawn Egg.png'
    },
    ['minecraft:skull_banner_pattern'] = {
        mod = 'Minecraft',
        name = 'Skull Charge Banner Pattern',
        url = 'https://mine' .. 'craft.wiki/w/Skull_Charge_Banner_Pattern',
        image = 'Skull Charge Banner Pattern.png'
    },
    ['minecraft:slime_ball'] = {
        mod = 'Minecraft',
        name = 'Slimeball',
        url = 'https://mine' .. 'craft.wiki/w/Slimeball',
        image = 'Slimeball.png'
    },
    ['minecraft:slime_block'] = {
        mod = 'Minecraft',
        name = 'Slime Block',
        url = 'https://mine' .. 'craft.wiki/w/Slime_Block',
        image = 'Slime Block.png'
    },
    ['minecraft:slime_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Slime Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Slime_Spawn_Egg',
        image = 'Slime Spawn Egg.png'
    },
    ['minecraft:small_amethyst_bud'] = {
        mod = 'Minecraft',
        name = 'Small Amethyst Bud',
        url = 'https://mine' .. 'craft.wiki/w/Small_Amethyst_Bud',
        image = 'Small Amethyst Bud.png'
    },
    ['minecraft:small_dripleaf'] = {
        mod = 'Minecraft',
        name = 'Small Dripleaf',
        url = 'https://mine' .. 'craft.wiki/w/Small_Dripleaf',
        image = 'Small Dripleaf.png'
    },
    ['minecraft:smithing_table'] = {
        mod = 'Minecraft',
        name = 'Smithing Table',
        url = 'https://mine' .. 'craft.wiki/w/Smithing_Table',
        image = 'Smithing Table.png'
    },
    ['minecraft:smoker'] = {
        mod = 'Minecraft',
        name = 'Smoker',
        url = 'https://mine' .. 'craft.wiki/w/Smoker',
        image = 'Smoker.png'
    },
    ['minecraft:smooth_basalt'] = {
        mod = 'Minecraft',
        name = 'Smooth Basalt',
        url = 'https://mine' .. 'craft.wiki/w/Smooth_Basalt',
        image = 'Smooth Basalt.png'
    },
    ['minecraft:smooth_quartz'] = {
        mod = 'Minecraft',
        name = 'Smooth Quartz Block',
        url = 'https://mine' .. 'craft.wiki/w/Smooth_Quartz_Block',
        image = 'Smooth Quartz Block.png'
    },
    ['minecraft:smooth_quartz_slab'] = {
        mod = 'Minecraft',
        name = 'Smooth Quartz Slab',
        url = 'https://mine' .. 'craft.wiki/w/Smooth_Quartz_Slab',
        image = 'Smooth Quartz Slab.png'
    },
    ['minecraft:smooth_quartz_stairs'] = {
        mod = 'Minecraft',
        name = 'Smooth Quartz Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Smooth_Quartz_Stairs',
        image = 'Smooth Quartz Stairs.png'
    },
    ['minecraft:smooth_red_sandstone'] = {
        mod = 'Minecraft',
        name = 'Smooth Red Sandstone',
        url = 'https://mine' .. 'craft.wiki/w/Smooth_Red_Sandstone',
        image = 'Smooth Red Sandstone.png'
    },
    ['minecraft:smooth_red_sandstone_slab'] = {
        mod = 'Minecraft',
        name = 'Smooth Red Sandstone Slab',
        url = 'https://mine' .. 'craft.wiki/w/Smooth_Red_Sandstone_Slab',
        image = 'Smooth Red Sandstone Slab.png'
    },
    ['minecraft:smooth_red_sandstone_stairs'] = {
        mod = 'Minecraft',
        name = 'Smooth Red Sandstone Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Smooth_Red_Sandstone_Stairs',
        image = 'Smooth Red Sandstone Stairs.png'
    },
    ['minecraft:smooth_sandstone'] = {
        mod = 'Minecraft',
        name = 'Smooth Sandstone',
        url = 'https://mine' .. 'craft.wiki/w/Smooth_Sandstone',
        image = 'Smooth Sandstone.png'
    },
    ['minecraft:smooth_sandstone_slab'] = {
        mod = 'Minecraft',
        name = 'Smooth Sandstone Slab',
        url = 'https://mine' .. 'craft.wiki/w/Smooth_Sandstone_Slab',
        image = 'Smooth Sandstone Slab.png'
    },
    ['minecraft:smooth_sandstone_stairs'] = {
        mod = 'Minecraft',
        name = 'Smooth Sandstone Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Smooth_Sandstone_Stairs',
        image = 'Smooth Sandstone Stairs.png'
    },
    ['minecraft:smooth_stone'] = {
        mod = 'Minecraft',
        name = 'Smooth Stone',
        url = 'https://mine' .. 'craft.wiki/w/Smooth_Stone',
        image = 'Smooth Stone.png'
    },
    ['minecraft:smooth_stone_slab'] = {
        mod = 'Minecraft',
        name = 'Smooth Stone Slab',
        url = 'https://mine' .. 'craft.wiki/w/Smooth_Stone_Slab',
        image = 'Smooth Stone Slab.png'
    },
    ['minecraft:snow'] = {
        mod = 'Minecraft',
        name = 'Snow',
        url = 'https://mine' .. 'craft.wiki/w/Snow',
        image = 'Snow.png'
    },
    ['minecraft:snow_block'] = {
        mod = 'Minecraft',
        name = 'Snow Block',
        url = 'https://mine' .. 'craft.wiki/w/Snow_Block',
        image = 'Snow Block.png'
    },
    ['minecraft:snowball'] = {
        mod = 'Minecraft',
        name = 'Snowball',
        url = 'https://mine' .. 'craft.wiki/w/Snowball',
        image = 'Snowball.png'
    },
    ['minecraft:soul_campfire'] = {
        mod = 'Minecraft',
        name = 'Soul Campfire',
        url = 'https://mine' .. 'craft.wiki/w/Soul_Campfire',
        image = 'Soul Campfire.png'
    },
    ['minecraft:soul_lantern'] = {
        mod = 'Minecraft',
        name = 'Soul Lantern',
        url = 'https://mine' .. 'craft.wiki/w/Soul_Lantern',
        image = 'Soul Lantern.png'
    },
    ['minecraft:soul_sand'] = {
        mod = 'Minecraft',
        name = 'Soul Sand',
        url = 'https://mine' .. 'craft.wiki/w/Soul_Sand',
        image = 'Soul Sand.png',
        shiftt = 'Found underground on The Moon or by Bulk Haunting Sand (lighting Moon Sand on fire makes soul flame).'
    },
    ['minecraft:soul_soil'] = {
        mod = 'Minecraft',
        name = 'Soul Soil',
        url = 'https://mine' .. 'craft.wiki/w/Soul_Soil',
        image = 'Soul Soil.png'
    },
    ['minecraft:soul_torch'] = {
        mod = 'Minecraft',
        name = 'Soul Torch',
        url = 'https://mine' .. 'craft.wiki/w/Soul_Torch',
        image = 'Soul Torch.png'
    },
    ['minecraft:spawner'] = {
        mod = 'Minecraft',
        name = 'Spawner',
        url = 'https://mine' .. 'craft.wiki/w/Spawner',
        image = 'Spawner.png'
    },
    ['minecraft:spectral_arrow'] = {
        mod = 'Minecraft',
        name = 'Spectral Arrow',
        url = 'https://mine' .. 'craft.wiki/w/Spectral_Arrow',
        image = 'Spectral Arrow.png'
    },
    ['minecraft:spider_eye'] = {
        mod = 'Minecraft',
        name = 'Spider Eye',
        food = {
            hunger = 2,
            saturation = 3.2
        },
        url = 'https://mine' .. 'craft.wiki/w/Spider_Eye',
        image = 'Spider Eye.png'
    },
    ['minecraft:spider_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Spider Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Spider_Spawn_Egg',
        image = 'Spider Spawn Egg.png'
    },
    ['minecraft:splash_potion'] = {
        mod = 'Minecraft',
        name = 'Splash Potion',
        url = 'https://mine' .. 'craft.wiki/w/Splash_Potion',
        image = 'Splash Potion.png'
    },
    ['minecraft:sponge'] = {
        mod = 'Minecraft',
        name = 'Sponge',
        url = 'https://mine' .. 'craft.wiki/w/Sponge',
        image = 'Sponge.png'
    },
    ['minecraft:spore_blossom'] = {
        mod = 'Minecraft',
        name = 'Spore Blossom',
        url = 'https://mine' .. 'craft.wiki/w/Spore_Blossom',
        image = 'Spore Blossom.png'
    },
    ['minecraft:spruce_boat'] = {
        mod = 'Minecraft',
        name = 'Spruce Boat',
        url = 'https://mine' .. 'craft.wiki/w/Spruce_Boat',
        image = 'Spruce Boat.png'
    },
    ['minecraft:spruce_button'] = {
        mod = 'Minecraft',
        name = 'Spruce Button',
        url = 'https://mine' .. 'craft.wiki/w/Spruce_Button',
        image = 'Spruce Button.png'
    },
    ['minecraft:spruce_door'] = {
        mod = 'Minecraft',
        name = 'Spruce Door',
        url = 'https://mine' .. 'craft.wiki/w/Spruce_Door',
        image = 'Spruce Door.png'
    },
    ['minecraft:spruce_fence'] = {
        mod = 'Minecraft',
        name = 'Spruce Fence',
        url = 'https://mine' .. 'craft.wiki/w/Spruce_Fence',
        image = 'Spruce Fence.png'
    },
    ['minecraft:spruce_fence_gate'] = {
        mod = 'Minecraft',
        name = 'Spruce Fence Gate',
        url = 'https://mine' .. 'craft.wiki/w/Spruce_Fence_Gate',
        image = 'Spruce Fence Gate.png'
    },
    ['minecraft:spruce_leaves'] = {
        mod = 'Minecraft',
        name = 'Spruce Leaves',
        url = 'https://mine' .. 'craft.wiki/w/Spruce_Leaves',
        image = 'Spruce Leaves.png'
    },
    ['minecraft:spruce_log'] = {
        mod = 'Minecraft',
        name = 'Spruce Log',
        url = 'https://mine' .. 'craft.wiki/w/Spruce_Log',
        image = 'Spruce Log.png'
    },
    ['minecraft:spruce_planks'] = {
        mod = 'Minecraft',
        name = 'Spruce Planks',
        url = 'https://mine' .. 'craft.wiki/w/Spruce_Planks',
        image = 'Spruce Planks.png'
    },
    ['minecraft:spruce_pressure_plate'] = {
        mod = 'Minecraft',
        name = 'Spruce Pressure Plate',
        url = 'https://mine' .. 'craft.wiki/w/Spruce_Pressure_Plate',
        image = 'Spruce Pressure Plate.png'
    },
    ['minecraft:spruce_sapling'] = {
        mod = 'Minecraft',
        name = 'Spruce Sapling',
        url = 'https://mine' .. 'craft.wiki/w/Spruce_Sapling',
        image = 'Spruce Sapling.png'
    },
    ['minecraft:spruce_sign'] = {
        mod = 'Minecraft',
        name = 'Spruce Sign',
        url = 'https://mine' .. 'craft.wiki/w/Spruce_Sign',
        image = 'Spruce Sign.png'
    },
    ['minecraft:spruce_slab'] = {
        mod = 'Minecraft',
        name = 'Spruce Slab',
        url = 'https://mine' .. 'craft.wiki/w/Spruce_Slab',
        image = 'Spruce Slab.png'
    },
    ['minecraft:spruce_stairs'] = {
        mod = 'Minecraft',
        name = 'Spruce Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Spruce_Stairs',
        image = 'Spruce Stairs.png'
    },
    ['minecraft:spruce_trapdoor'] = {
        mod = 'Minecraft',
        name = 'Spruce Trapdoor',
        url = 'https://mine' .. 'craft.wiki/w/Spruce_Trapdoor',
        image = 'Spruce Trapdoor.png'
    },
    ['minecraft:spruce_wood'] = {
        mod = 'Minecraft',
        name = 'Spruce Wood',
        url = 'https://mine' .. 'craft.wiki/w/Spruce_Wood',
        image = 'Spruce Wood.png'
    },
    ['minecraft:spyglass'] = {
        mod = 'Minecraft',
        name = 'Spyglass',
        url = 'https://mine' .. 'craft.wiki/w/Spyglass',
        image = 'Spyglass.png'
    },
    ['minecraft:squid_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Squid Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Squid_Spawn_Egg',
        image = 'Squid Spawn Egg.png'
    },
    ['minecraft:stick'] = {
        mod = 'Minecraft',
        name = 'Stick',
        url = 'https://mine' .. 'craft.wiki/w/Stick',
        image = 'Stick.png'
    },
    ['minecraft:sticky_piston'] = {
        mod = 'Minecraft',
        name = 'Sticky Piston',
        url = 'https://mine' .. 'craft.wiki/w/Sticky_Piston',
        image = 'Sticky Piston.png'
    },
    ['minecraft:stone'] = {
        mod = 'Minecraft',
        name = 'Stone',
        url = 'https://mine' .. 'craft.wiki/w/Stone',
        image = 'Stone.png'
    },
    ['minecraft:stone_axe'] = {
        mod = 'Minecraft',
        name = 'Stone Axe',
        url = 'https://mine' .. 'craft.wiki/w/Stone_Axe',
        image = 'Stone Axe.png'
    },
    ['minecraft:stone_brick_slab'] = {
        mod = 'Minecraft',
        name = 'Stone Brick Slab',
        url = 'https://mine' .. 'craft.wiki/w/Stone_Brick_Slab',
        image = 'Stone Brick Slab.png'
    },
    ['minecraft:stone_brick_stairs'] = {
        mod = 'Minecraft',
        name = 'Stone Brick Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Stone_Brick_Stairs',
        image = 'Stone Brick Stairs.png'
    },
    ['minecraft:stone_brick_wall'] = {
        mod = 'Minecraft',
        name = 'Stone Brick Wall',
        url = 'https://mine' .. 'craft.wiki/w/Stone_Brick_Wall',
        image = 'Stone Brick Wall.png'
    },
    ['minecraft:stone_bricks'] = {
        mod = 'Minecraft',
        name = 'Stone Bricks',
        url = 'https://mine' .. 'craft.wiki/w/Stone_Bricks',
        image = 'Stone Bricks.png'
    },
    ['minecraft:stone_button'] = {
        mod = 'Minecraft',
        name = 'Stone Button',
        url = 'https://mine' .. 'craft.wiki/w/Stone_Button',
        image = 'Stone Button.png'
    },
    ['minecraft:stone_hoe'] = {
        mod = 'Minecraft',
        name = 'Stone Hoe',
        url = 'https://mine' .. 'craft.wiki/w/Stone_Hoe',
        image = 'Stone Hoe.png'
    },
    ['minecraft:stone_pickaxe'] = {
        mod = 'Minecraft',
        name = 'Stone Pickaxe',
        url = 'https://mine' .. 'craft.wiki/w/Stone_Pickaxe',
        image = 'Stone Pickaxe.png'
    },
    ['minecraft:stone_pressure_plate'] = {
        mod = 'Minecraft',
        name = 'Stone Pressure Plate',
        url = 'https://mine' .. 'craft.wiki/w/Stone_Pressure_Plate',
        image = 'Stone Pressure Plate.png'
    },
    ['minecraft:stone_shovel'] = {
        mod = 'Minecraft',
        name = 'Stone Shovel',
        url = 'https://mine' .. 'craft.wiki/w/Stone_Shovel',
        image = 'Stone Shovel.png'
    },
    ['minecraft:stone_slab'] = {
        mod = 'Minecraft',
        name = 'Stone Slab',
        url = 'https://mine' .. 'craft.wiki/w/Stone_Slab',
        image = 'Stone Slab.png'
    },
    ['minecraft:stone_stairs'] = {
        mod = 'Minecraft',
        name = 'Stone Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Stone_Stairs',
        image = 'Stone Stairs.png'
    },
    ['minecraft:stone_sword'] = {
        mod = 'Minecraft',
        name = 'Stone Sword',
        url = 'https://mine' .. 'craft.wiki/w/Stone_Sword',
        image = 'Stone Sword.png'
    },
    ['minecraft:stonecutter'] = {
        mod = 'Minecraft',
        name = 'Stonecutter',
        url = 'https://mine' .. 'craft.wiki/w/Stonecutter',
        image = 'Stonecutter.png'
    },
    ['minecraft:stray_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Stray Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Stray_Spawn_Egg',
        image = 'Stray Spawn Egg.png'
    },
    ['minecraft:strider_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Strider Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Strider_Spawn_Egg',
        image = 'Strider Spawn Egg.png'
    },
    ['minecraft:string'] = {
        mod = 'Minecraft',
        name = 'String',
        url = 'https://mine' .. 'craft.wiki/w/String',
        image = 'String.png'
    },
    ['minecraft:stripped_acacia_log'] = {
        mod = 'Minecraft',
        name = 'Stripped Acacia Log',
        url = 'https://mine' .. 'craft.wiki/w/Stripped_Acacia_Log',
        image = 'Stripped Acacia Log.png'
    },
    ['minecraft:stripped_acacia_wood'] = {
        mod = 'Minecraft',
        name = 'Stripped Acacia Wood',
        url = 'https://mine' .. 'craft.wiki/w/Stripped_Acacia_Wood',
        image = 'Stripped Acacia Wood.png'
    },
    ['minecraft:stripped_birch_log'] = {
        mod = 'Minecraft',
        name = 'Stripped Birch Log',
        url = 'https://mine' .. 'craft.wiki/w/Stripped_Birch_Log',
        image = 'Stripped Birch Log.png'
    },
    ['minecraft:stripped_birch_wood'] = {
        mod = 'Minecraft',
        name = 'Stripped Birch Wood',
        url = 'https://mine' .. 'craft.wiki/w/Stripped_Birch_Wood',
        image = 'Stripped Birch Wood.png'
    },
    ['minecraft:stripped_crimson_hyphae'] = {
        mod = 'Minecraft',
        name = 'Stripped Crimson Hyphae',
        url = 'https://mine' .. 'craft.wiki/w/Stripped_Crimson_Hyphae',
        image = 'Stripped Crimson Hyphae.png'
    },
    ['minecraft:stripped_crimson_stem'] = {
        mod = 'Minecraft',
        name = 'Stripped Crimson Stem',
        url = 'https://mine' .. 'craft.wiki/w/Stripped_Crimson_Stem',
        image = 'Stripped Crimson Stem.png'
    },
    ['minecraft:stripped_dark_oak_log'] = {
        mod = 'Minecraft',
        name = 'Stripped Dark Oak Log',
        url = 'https://mine' .. 'craft.wiki/w/Stripped_Dark_Oak_Log',
        image = 'Stripped Dark Oak Log.png'
    },
    ['minecraft:stripped_dark_oak_wood'] = {
        mod = 'Minecraft',
        name = 'Stripped Dark Oak Wood',
        url = 'https://mine' .. 'craft.wiki/w/Stripped_Dark_Oak_Wood',
        image = 'Stripped Dark Oak Wood.png'
    },
    ['minecraft:stripped_jungle_log'] = {
        mod = 'Minecraft',
        name = 'Stripped Jungle Log',
        url = 'https://mine' .. 'craft.wiki/w/Stripped_Jungle_Log',
        image = 'Stripped Jungle Log.png'
    },
    ['minecraft:stripped_jungle_wood'] = {
        mod = 'Minecraft',
        name = 'Stripped Jungle Wood',
        url = 'https://mine' .. 'craft.wiki/w/Stripped_Jungle_Wood',
        image = 'Stripped Jungle Wood.png'
    },
    ['minecraft:stripped_oak_log'] = {
        mod = 'Minecraft',
        name = 'Stripped Oak Log',
        url = 'https://mine' .. 'craft.wiki/w/Stripped_Oak_Log',
        image = 'Stripped Oak Log.png'
    },
    ['minecraft:stripped_oak_wood'] = {
        mod = 'Minecraft',
        name = 'Stripped Oak Wood',
        url = 'https://mine' .. 'craft.wiki/w/Stripped_Oak_Wood',
        image = 'Stripped Oak Wood.png'
    },
    ['minecraft:stripped_spruce_log'] = {
        mod = 'Minecraft',
        name = 'Stripped Spruce Log',
        url = 'https://mine' .. 'craft.wiki/w/Stripped_Spruce_Log',
        image = 'Stripped Spruce Log.png'
    },
    ['minecraft:stripped_spruce_wood'] = {
        mod = 'Minecraft',
        name = 'Stripped Spruce Wood',
        url = 'https://mine' .. 'craft.wiki/w/Stripped_Spruce_Wood',
        image = 'Stripped Spruce Wood.png'
    },
    ['minecraft:stripped_warped_hyphae'] = {
        mod = 'Minecraft',
        name = 'Stripped Warped Hyphae',
        url = 'https://mine' .. 'craft.wiki/w/Stripped_Warped_Hyphae',
        image = 'Stripped Warped Hyphae.png'
    },
    ['minecraft:stripped_warped_stem'] = {
        mod = 'Minecraft',
        name = 'Stripped Warped Stem',
        url = 'https://mine' .. 'craft.wiki/w/Stripped_Warped_Stem',
        image = 'Stripped Warped Stem.png'
    },
    ['minecraft:structure_block'] = {
        mod = 'Minecraft',
        name = 'Structure Block',
        url = 'https://mine' .. 'craft.wiki/w/Structure_Block',
        image = 'Structure Block.png'
    },
    ['minecraft:structure_void'] = {
        mod = 'Minecraft',
        name = 'Structure Void',
        url = 'https://mine' .. 'craft.wiki/w/Structure_Void',
        image = 'Structure Void.png'
    },
    ['minecraft:sugar'] = {
        mod = 'Minecraft',
        name = 'Sugar',
        url = 'https://mine' .. 'craft.wiki/w/Sugar',
        image = 'Sugar.png'
    },
    ['minecraft:sugar_cane'] = {
        mod = 'Minecraft',
        name = 'Sugar Cane',
        url = 'https://mine' .. 'craft.wiki/w/Sugar_Cane',
        image = 'Sugar Cane.png'
    },
    ['minecraft:sunflower'] = {
        mod = 'Minecraft',
        name = 'Sunflower',
        url = 'https://mine' .. 'craft.wiki/w/Sunflower',
        image = 'Sunflower.png'
    },
    ['minecraft:suspicious_stew'] = {
        mod = 'Minecraft',
        name = 'Suspicious Stew',
        food = {
            hunger = 6,
            saturation = 7.2
        },
        url = 'https://mine' .. 'craft.wiki/w/Suspicious_Stew',
        image = 'Suspicious Stew.png'
    },
    ['minecraft:sweet_berries'] = {
        mod = 'Minecraft',
        name = 'Sweet Berries',
        food = {
            hunger = 2,
            saturation = 0.4
        },
        url = 'https://mine' .. 'craft.wiki/w/Sweet_Berries',
        image = 'Sweet Berries.png'
    },
    ['minecraft:tall_grass'] = {
        mod = 'Minecraft',
        name = 'Tall Grass',
        url = 'https://mine' .. 'craft.wiki/w/Tall_Grass',
        image = 'Tall Grass.png'
    },
    ['minecraft:target'] = {
        mod = 'Minecraft',
        name = 'Target',
        url = 'https://mine' .. 'craft.wiki/w/Target',
        image = 'Target.png'
    },
    ['minecraft:terracotta'] = {
        mod = 'Minecraft',
        name = 'Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Terracotta',
        image = 'Terracotta.png'
    },
    ['minecraft:tinted_glass'] = {
        mod = 'Minecraft',
        name = 'Tinted Glass',
        url = 'https://mine' .. 'craft.wiki/w/Tinted_Glass',
        image = 'Tinted Glass.png'
    },
    ['minecraft:tipped_arrow'] = {
        mod = 'Minecraft',
        name = 'Tipped Arrow',
        url = 'https://mine' .. 'craft.wiki/w/Tipped_Arrow',
        image = 'Tipped Arrow.png'
    },
    ['minecraft:tnt'] = {
        mod = 'Minecraft',
        name = 'TNT',
        url = 'https://mine' .. 'craft.wiki/w/TNT',
        image = 'TNT.png'
    },
    ['minecraft:tnt_minecart'] = {
        mod = 'Minecraft',
        name = 'Minecart with TNT',
        url = 'https://mine' .. 'craft.wiki/w/Minecart_with_TNT',
        image = 'Minecart with TNT.png'
    },
    ['minecraft:torch'] = {
        mod = 'Minecraft',
        name = 'Torch',
        url = 'https://mine' .. 'craft.wiki/w/Torch',
        image = 'Torch.png'
    },
    ['minecraft:totem_of_undying'] = {
        mod = 'Minecraft',
        name = 'Totem of Undying',
        url = 'https://mine' .. 'craft.wiki/w/Totem_of_Undying',
        image = 'Totem of Undying.png'
    },
    ['minecraft:trader_llama_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Trader Llama Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Trader_Llama_Spawn_Egg',
        image = 'Trader Llama Spawn Egg.png'
    },
    ['minecraft:trapped_chest'] = {
        mod = 'Minecraft',
        name = 'Trapped Chest',
        url = 'https://mine' .. 'craft.wiki/w/Trapped_Chest',
        image = 'Trapped Chest.png'
    },
    ['minecraft:trident'] = {
        mod = 'Minecraft',
        name = 'Trident',
        url = 'https://mine' .. 'craft.wiki/w/Trident',
        image = 'Trident.png'
    },
    ['minecraft:tripwire_hook'] = {
        mod = 'Minecraft',
        name = 'Tripwire Hook',
        url = 'https://mine' .. 'craft.wiki/w/Tripwire_Hook',
        image = 'Tripwire Hook.png'
    },
    ['minecraft:tropical_fish'] = {
        mod = 'Minecraft',
        name = 'Tropical Fish',
        food = {
            hunger = 1,
            saturation = 0.2
        },
        url = 'https://mine' .. 'craft.wiki/w/Tropical_Fish_(item)',
        image = 'Tropical Fish.png'
    },
    ['minecraft:tropical_fish_bucket'] = {
        mod = 'Minecraft',
        name = 'Bucket of Tropical Fish',
        url = 'https://mine' .. 'craft.wiki/w/Bucket_of_Tropical_Fish',
        image = 'Bucket of Tropical Fish.png'
    },
    ['minecraft:tropical_fish_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Tropical Fish Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Tropical_Fish_Spawn_Egg',
        image = 'Tropical Fish Spawn Egg.png'
    },
    ['minecraft:tube_coral'] = {
        mod = 'Minecraft',
        name = 'Tube Coral',
        url = 'https://mine' .. 'craft.wiki/w/Tube_Coral',
        image = 'Tube Coral.png'
    },
    ['minecraft:tube_coral_block'] = {
        mod = 'Minecraft',
        name = 'Tube Coral Block',
        url = 'https://mine' .. 'craft.wiki/w/Tube_Coral_Block',
        image = 'Tube Coral Block.png'
    },
    ['minecraft:tube_coral_fan'] = {
        mod = 'Minecraft',
        name = 'Tube Coral Fan',
        url = 'https://mine' .. 'craft.wiki/w/Tube_Coral_Fan',
        image = 'Tube Coral Fan.png'
    },
    ['minecraft:tuff'] = {
        mod = 'Minecraft',
        name = 'Tuff',
        url = 'https://mine' .. 'craft.wiki/w/Tuff',
        image = 'Tuff.png'
    },
    ['minecraft:turtle_egg'] = {
        mod = 'Minecraft',
        name = 'Turtle Egg',
        url = 'https://mine' .. 'craft.wiki/w/Turtle_Egg',
        image = 'Turtle Egg.png'
    },
    ['minecraft:turtle_helmet'] = {
        mod = 'Minecraft',
        name = 'Turtle Shell',
        url = 'https://mine' .. 'craft.wiki/w/Turtle_Shell',
        image = 'Turtle Shell.png'
    },
    ['minecraft:turtle_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Turtle Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Turtle_Spawn_Egg',
        image = 'Turtle Spawn Egg.png'
    },
    ['minecraft:twisting_vines'] = {
        mod = 'Minecraft',
        name = 'Twisting Vines',
        url = 'https://mine' .. 'craft.wiki/w/Twisting_Vines',
        image = 'Twisting Vines.png'
    },
    ['minecraft:vex_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Vex Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Vex_Spawn_Egg',
        image = 'Vex Spawn Egg.png'
    },
    ['minecraft:villager_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Villager Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Villager_Spawn_Egg',
        image = 'Villager Spawn Egg.png'
    },
    ['minecraft:vindicator_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Vindicator Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Vindicator_Spawn_Egg',
        image = 'Vindicator Spawn Egg.png'
    },
    ['minecraft:vine'] = {
        mod = 'Minecraft',
        name = 'Vines',
        url = 'https://mine' .. 'craft.wiki/w/Vines',
        image = 'Vines.png'
    },
    ['minecraft:wandering_trader_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Wandering Trader Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Wandering_Trader_Spawn_Egg',
        image = 'Wandering Trader Spawn Egg.png'
    },
    ['minecraft:warped_button'] = {
        mod = 'Minecraft',
        name = 'Warped Button',
        url = 'https://mine' .. 'craft.wiki/w/Warped_Button',
        image = 'Warped Button.png'
    },
    ['minecraft:warped_door'] = {
        mod = 'Minecraft',
        name = 'Warped Door',
        url = 'https://mine' .. 'craft.wiki/w/Warped_Door',
        image = 'Warped Door.png'
    },
    ['minecraft:warped_fence'] = {
        mod = 'Minecraft',
        name = 'Warped Fence',
        url = 'https://mine' .. 'craft.wiki/w/Warped_Fence',
        image = 'Warped Fence.png'
    },
    ['minecraft:warped_fence_gate'] = {
        mod = 'Minecraft',
        name = 'Warped Fence Gate',
        url = 'https://mine' .. 'craft.wiki/w/Warped_Fence_Gate',
        image = 'Warped Fence Gate.png'
    },
    ['minecraft:warped_fungus'] = {
        mod = 'Minecraft',
        name = 'Warped Fungus',
        url = 'https://mine' .. 'craft.wiki/w/Warped_Fungus',
        image = 'Warped Fungus.png'
    },
    ['minecraft:warped_fungus_on_a_stick'] = {
        mod = 'Minecraft',
        name = 'Warped Fungus on a Stick',
        url = 'https://mine' .. 'craft.wiki/w/Warped_Fungus_on_a_Stick',
        image = 'Warped Fungus on a Stick.png'
    },
    ['minecraft:warped_hyphae'] = {
        mod = 'Minecraft',
        name = 'Warped Hyphae',
        url = 'https://mine' .. 'craft.wiki/w/Warped_Hyphae',
        image = 'Warped Hyphae.png'
    },
    ['minecraft:warped_nylium'] = {
        mod = 'Minecraft',
        name = 'Warped Nylium',
        url = 'https://mine' .. 'craft.wiki/w/Warped_Nylium',
        image = 'Warped Nylium.png'
    },
    ['minecraft:warped_planks'] = {
        mod = 'Minecraft',
        name = 'Warped Planks',
        url = 'https://mine' .. 'craft.wiki/w/Warped_Planks',
        image = 'Warped Planks.png'
    },
    ['minecraft:warped_pressure_plate'] = {
        mod = 'Minecraft',
        name = 'Warped Pressure Plate',
        url = 'https://mine' .. 'craft.wiki/w/Warped_Pressure_Plate',
        image = 'Warped Pressure Plate.png'
    },
    ['minecraft:warped_roots'] = {
        mod = 'Minecraft',
        name = 'Warped Roots',
        url = 'https://mine' .. 'craft.wiki/w/Warped_Roots',
        image = 'Warped Roots.png'
    },
    ['minecraft:warped_sign'] = {
        mod = 'Minecraft',
        name = 'Warped Sign',
        url = 'https://mine' .. 'craft.wiki/w/Warped_Sign',
        image = 'Warped Sign.png'
    },
    ['minecraft:warped_slab'] = {
        mod = 'Minecraft',
        name = 'Warped Slab',
        url = 'https://mine' .. 'craft.wiki/w/Warped_Slab',
        image = 'Warped Slab.png'
    },
    ['minecraft:warped_stairs'] = {
        mod = 'Minecraft',
        name = 'Warped Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Warped_Stairs',
        image = 'Warped Stairs.png'
    },
    ['minecraft:warped_stem'] = {
        mod = 'Minecraft',
        name = 'Warped Stem',
        url = 'https://mine' .. 'craft.wiki/w/Warped_Stem',
        image = 'Warped Stem.png'
    },
    ['minecraft:warped_trapdoor'] = {
        mod = 'Minecraft',
        name = 'Warped Trapdoor',
        url = 'https://mine' .. 'craft.wiki/w/Warped_Trapdoor',
        image = 'Warped Trapdoor.png'
    },
    ['minecraft:warped_wart_block'] = {
        mod = 'Minecraft',
        name = 'Warped Wart Block',
        url = 'https://mine' .. 'craft.wiki/w/Warped_Wart_Block',
        image = 'Warped Wart Block.png'
    },
    ['minecraft:water_bucket'] = {
        mod = 'Minecraft',
        name = 'Water Bucket',
        url = 'https://mine' .. 'craft.wiki/w/Water_Bucket',
        image = 'Water Bucket.png'
    },
    ['minecraft:waxed_copper_block'] = {
        mod = 'Minecraft',
        name = 'Waxed Block of Copper',
        url = 'https://mine' .. 'craft.wiki/w/Waxed_Block_of_Copper',
        image = 'Waxed Block of Copper.png'
    },
    ['minecraft:waxed_cut_copper'] = {
        mod = 'Minecraft',
        name = 'Waxed Cut Copper',
        url = 'https://mine' .. 'craft.wiki/w/Waxed_Cut_Copper',
        image = 'Waxed Cut Copper.png'
    },
    ['minecraft:waxed_cut_copper_slab'] = {
        mod = 'Minecraft',
        name = 'Waxed Cut Copper Slab',
        url = 'https://mine' .. 'craft.wiki/w/Waxed_Cut_Copper_Slab',
        image = 'Waxed Cut Copper Slab.png'
    },
    ['minecraft:waxed_cut_copper_stairs'] = {
        mod = 'Minecraft',
        name = 'Waxed Cut Copper Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Waxed_Cut_Copper_Stairs',
        image = 'Waxed Cut Copper Stairs.png'
    },
    ['minecraft:waxed_exposed_copper'] = {
        mod = 'Minecraft',
        name = 'Waxed Exposed Copper',
        url = 'https://mine' .. 'craft.wiki/w/Waxed_Exposed_Copper',
        image = 'Waxed Exposed Copper.png'
    },
    ['minecraft:waxed_exposed_cut_copper'] = {
        mod = 'Minecraft',
        name = 'Waxed Exposed Cut Copper',
        url = 'https://mine' .. 'craft.wiki/w/Waxed_Exposed_Cut_Copper',
        image = 'Waxed Exposed Cut Copper.png'
    },
    ['minecraft:waxed_exposed_cut_copper_slab'] = {
        mod = 'Minecraft',
        name = 'Waxed Exposed Cut Copper Slab',
        url = 'https://mine' .. 'craft.wiki/w/Waxed_Exposed_Cut_Copper_Slab',
        image = 'Waxed Exposed Cut Copper Slab.png'
    },
    ['minecraft:waxed_exposed_cut_copper_stairs'] = {
        mod = 'Minecraft',
        name = 'Waxed Exposed Cut Copper Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Waxed_Exposed_Cut_Copper_Stairs',
        image = 'Waxed Exposed Cut Copper Stairs.png'
    },
    ['minecraft:waxed_oxidized_copper'] = {
        mod = 'Minecraft',
        name = 'Waxed Oxidized Copper',
        url = 'https://mine' .. 'craft.wiki/w/Waxed_Oxidized_Copper',
        image = 'Waxed Oxidized Copper.png'
    },
    ['minecraft:waxed_oxidized_cut_copper'] = {
        mod = 'Minecraft',
        name = 'Waxed Oxidized Cut Copper',
        url = 'https://mine' .. 'craft.wiki/w/Waxed_Oxidized_Cut_Copper',
        image = 'Waxed Oxidized Cut Copper.png'
    },
    ['minecraft:waxed_oxidized_cut_copper_slab'] = {
        mod = 'Minecraft',
        name = 'Waxed Oxidized Cut Copper Slab',
        url = 'https://mine' .. 'craft.wiki/w/Waxed_Oxidized_Cut_Copper_Slab',
        image = 'Waxed Oxidized Cut Copper Slab.png'
    },
    ['minecraft:waxed_oxidized_cut_copper_stairs'] = {
        mod = 'Minecraft',
        name = 'Waxed Oxidized Cut Copper Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Waxed_Oxidized_Cut_Copper_Stairs',
        image = 'Waxed Oxidized Cut Copper Stairs.png'
    },
    ['minecraft:waxed_weathered_copper'] = {
        mod = 'Minecraft',
        name = 'Waxed Weathered Copper',
        url = 'https://mine' .. 'craft.wiki/w/Waxed_Weathered_Copper',
        image = 'Waxed Weathered Copper.png'
    },
    ['minecraft:waxed_weathered_cut_copper'] = {
        mod = 'Minecraft',
        name = 'Waxed Weathered Cut Copper',
        url = 'https://mine' .. 'craft.wiki/w/Waxed_Weathered_Cut_Copper',
        image = 'Waxed Weathered Cut Copper.png'
    },
    ['minecraft:waxed_weathered_cut_copper_slab'] = {
        mod = 'Minecraft',
        name = 'Waxed Weathered Cut Copper Slab',
        url = 'https://mine' .. 'craft.wiki/w/Waxed_Weathered_Cut_Copper_Slab',
        image = 'Waxed Weathered Cut Copper Slab.png'
    },
    ['minecraft:waxed_weathered_cut_copper_stairs'] = {
        mod = 'Minecraft',
        name = 'Waxed Weathered Cut Copper Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Waxed_Weathered_Cut_Copper_Stairs',
        image = 'Waxed Weathered Cut Copper Stairs.png'
    },
    ['minecraft:weathered_copper'] = {
        mod = 'Minecraft',
        name = 'Weathered Copper',
        url = 'https://mine' .. 'craft.wiki/w/Weathered_Copper',
        image = 'Weathered Copper.png'
    },
    ['minecraft:weathered_cut_copper'] = {
        mod = 'Minecraft',
        name = 'Weathered Cut Copper',
        url = 'https://mine' .. 'craft.wiki/w/Weathered_Cut_Copper',
        image = 'Weathered Cut Copper.png'
    },
    ['minecraft:weathered_cut_copper_slab'] = {
        mod = 'Minecraft',
        name = 'Weathered Cut Copper Slab',
        url = 'https://mine' .. 'craft.wiki/w/Weathered_Cut_Copper_Slab',
        image = 'Weathered Cut Copper Slab.png'
    },
    ['minecraft:weathered_cut_copper_stairs'] = {
        mod = 'Minecraft',
        name = 'Weathered Cut Copper Stairs',
        url = 'https://mine' .. 'craft.wiki/w/Weathered_Cut_Copper_Stairs',
        image = 'Weathered Cut Copper Stairs.png'
    },
    ['minecraft:weeping_vines'] = {
        mod = 'Minecraft',
        name = 'Weeping Vines',
        url = 'https://mine' .. 'craft.wiki/w/Weeping_Vines',
        image = 'Weeping Vines.png'
    },
    ['minecraft:wet_sponge'] = {
        mod = 'Minecraft',
        name = 'Wet Sponge',
        url = 'https://mine' .. 'craft.wiki/w/Wet_Sponge',
        image = 'Wet Sponge.png'
    },
    ['minecraft:wheat'] = {
        mod = 'Minecraft',
        name = 'Wheat',
        url = 'https://mine' .. 'craft.wiki/w/Wheat',
        image = 'Wheat.png'
    },
    ['minecraft:wheat_seeds'] = {
        mod = 'Minecraft',
        name = 'Wheat Seeds',
        url = 'https://mine' .. 'craft.wiki/w/Wheat_Seeds',
        image = 'Wheat Seeds.png'
    },
    ['minecraft:white_banner'] = {
        mod = 'Minecraft',
        name = 'White Banner',
        url = 'https://mine' .. 'craft.wiki/w/White_Banner',
        image = 'White Banner.png'
    },
    ['minecraft:white_bed'] = {
        mod = 'Minecraft',
        name = 'White Bed',
        url = 'https://mine' .. 'craft.wiki/w/White_Bed',
        image = 'White Bed.png'
    },
    ['minecraft:white_candle'] = {
        mod = 'Minecraft',
        name = 'White Candle',
        url = 'https://mine' .. 'craft.wiki/w/White_Candle',
        image = 'White Candle.png'
    },
    ['minecraft:white_carpet'] = {
        mod = 'Minecraft',
        name = 'White Carpet',
        url = 'https://mine' .. 'craft.wiki/w/White_Carpet',
        image = 'White Carpet.png'
    },
    ['minecraft:white_concrete'] = {
        mod = 'Minecraft',
        name = 'White Concrete',
        url = 'https://mine' .. 'craft.wiki/w/White_Concrete',
        image = 'White Concrete.png'
    },
    ['minecraft:white_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'White Concrete Powder',
        url = 'https://mine' .. 'craft.wiki/w/White_Concrete_Powder',
        image = 'White Concrete Powder.png'
    },
    ['minecraft:white_dye'] = {
        mod = 'Minecraft',
        name = 'White Dye',
        url = 'https://mine' .. 'craft.wiki/w/White_Dye',
        image = 'White Dye.png'
    },
    ['minecraft:white_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'White Glazed Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/White_Glazed_Terracotta',
        image = 'White Glazed Terracotta.png'
    },
    ['minecraft:white_shulker_box'] = {
        mod = 'Minecraft',
        name = 'White Shulker Box',
        url = 'https://mine' .. 'craft.wiki/w/White_Shulker_Box',
        image = 'White Shulker Box.png'
    },
    ['minecraft:white_stained_glass'] = {
        mod = 'Minecraft',
        name = 'White Stained Glass',
        url = 'https://mine' .. 'craft.wiki/w/White_Stained_Glass',
        image = 'White Stained Glass.png'
    },
    ['minecraft:white_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'White Stained Glass Pane',
        url = 'https://mine' .. 'craft.wiki/w/White_Stained_Glass_Pane',
        image = 'White Stained Glass Pane.png'
    },
    ['minecraft:white_terracotta'] = {
        mod = 'Minecraft',
        name = 'White Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/White_Terracotta',
        image = 'White Terracotta.png'
    },
    ['minecraft:white_tulip'] = {
        mod = 'Minecraft',
        name = 'White Tulip',
        url = 'https://mine' .. 'craft.wiki/w/White_Tulip',
        image = 'White Tulip.png'
    },
    ['minecraft:white_wool'] = {
        mod = 'Minecraft',
        name = 'White Wool',
        url = 'https://mine' .. 'craft.wiki/w/White_Wool',
        image = 'White Wool.png'
    },
    ['minecraft:witch_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Witch Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Witch_Spawn_Egg',
        image = 'Witch Spawn Egg.png'
    },
    ['minecraft:wither_rose'] = {
        mod = 'Minecraft',
        name = 'Wither Rose',
        url = 'https://mine' .. 'craft.wiki/w/Wither_Rose',
        image = 'Wither Rose.png'
    },
    ['minecraft:wither_skeleton_skull'] = {
        mod = 'Minecraft',
        name = 'Wither Skeleton Skull',
        url = 'https://mine' .. 'craft.wiki/w/Wither_Skeleton_Skull',
        image = 'Wither Skeleton Skull.png'
    },
    ['minecraft:wither_skeleton_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Wither Skeleton Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Wither_Skeleton_Spawn_Egg',
        image = 'Wither Skeleton Spawn Egg.png'
    },
    ['minecraft:wolf_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Wolf Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Wolf_Spawn_Egg',
        image = 'Wolf Spawn Egg.png'
    },
    ['minecraft:wooden_axe'] = {
        mod = 'Minecraft',
        name = 'Wooden Axe',
        url = 'https://mine' .. 'craft.wiki/w/Wooden_Axe',
        image = 'Wooden Axe.png'
    },
    ['minecraft:wooden_hoe'] = {
        mod = 'Minecraft',
        name = 'Wooden Hoe',
        url = 'https://mine' .. 'craft.wiki/w/Wooden_Hoe',
        image = 'Wooden Hoe.png'
    },
    ['minecraft:wooden_pickaxe'] = {
        mod = 'Minecraft',
        name = 'Wooden Pickaxe',
        url = 'https://mine' .. 'craft.wiki/w/Wooden_Pickaxe',
        image = 'Wooden Pickaxe.png'
    },
    ['minecraft:wooden_shovel'] = {
        mod = 'Minecraft',
        name = 'Wooden Shovel',
        url = 'https://mine' .. 'craft.wiki/w/Wooden_Shovel',
        image = 'Wooden Shovel.png'
    },
    ['minecraft:wooden_sword'] = {
        mod = 'Minecraft',
        name = 'Wooden Sword',
        url = 'https://mine' .. 'craft.wiki/w/Wooden_Sword',
        image = 'Wooden Sword.png'
    },
    ['minecraft:writable_book'] = {
        mod = 'Minecraft',
        name = 'Book and Quill',
        url = 'https://mine' .. 'craft.wiki/w/Book_and_Quill',
        image = 'Book and Quill.png'
    },
    ['minecraft:written_book'] = {
        mod = 'Minecraft',
        name = 'Written Book',
        url = 'https://mine' .. 'craft.wiki/w/Written_Book',
        image = 'Written Book.png'
    },
    ['minecraft:yellow_banner'] = {
        mod = 'Minecraft',
        name = 'Yellow Banner',
        url = 'https://mine' .. 'craft.wiki/w/Yellow_Banner',
        image = 'Yellow Banner.png'
    },
    ['minecraft:yellow_bed'] = {
        mod = 'Minecraft',
        name = 'Yellow Bed',
        url = 'https://mine' .. 'craft.wiki/w/Yellow_Bed',
        image = 'Yellow Bed.png'
    },
    ['minecraft:yellow_candle'] = {
        mod = 'Minecraft',
        name = 'Yellow Candle',
        url = 'https://mine' .. 'craft.wiki/w/Yellow_Candle',
        image = 'Yellow Candle.png'
    },
    ['minecraft:yellow_carpet'] = {
        mod = 'Minecraft',
        name = 'Yellow Carpet',
        url = 'https://mine' .. 'craft.wiki/w/Yellow_Carpet',
        image = 'Yellow Carpet.png'
    },
    ['minecraft:yellow_concrete'] = {
        mod = 'Minecraft',
        name = 'Yellow Concrete',
        url = 'https://mine' .. 'craft.wiki/w/Yellow_Concrete',
        image = 'Yellow Concrete.png'
    },
    ['minecraft:yellow_concrete_powder'] = {
        mod = 'Minecraft',
        name = 'Yellow Concrete Powder',
        url = 'https://mine' .. 'craft.wiki/w/Yellow_Concrete_Powder',
        image = 'Yellow Concrete Powder.png'
    },
    ['minecraft:yellow_dye'] = {
        mod = 'Minecraft',
        name = 'Yellow Dye',
        url = 'https://mine' .. 'craft.wiki/w/Yellow_Dye',
        image = 'Yellow Dye.png'
    },
    ['minecraft:yellow_glazed_terracotta'] = {
        mod = 'Minecraft',
        name = 'Yellow Glazed Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Yellow_Glazed_Terracotta',
        image = 'Yellow Glazed Terracotta.png'
    },
    ['minecraft:yellow_shulker_box'] = {
        mod = 'Minecraft',
        name = 'Yellow Shulker Box',
        url = 'https://mine' .. 'craft.wiki/w/Yellow_Shulker_Box',
        image = 'Yellow Shulker Box.png'
    },
    ['minecraft:yellow_stained_glass'] = {
        mod = 'Minecraft',
        name = 'Yellow Stained Glass',
        url = 'https://mine' .. 'craft.wiki/w/Yellow_Stained_Glass',
        image = 'Yellow Stained Glass.png'
    },
    ['minecraft:yellow_stained_glass_pane'] = {
        mod = 'Minecraft',
        name = 'Yellow Stained Glass Pane',
        url = 'https://mine' .. 'craft.wiki/w/Yellow_Stained_Glass_Pane',
        image = 'Yellow Stained Glass Pane.png'
    },
    ['minecraft:yellow_terracotta'] = {
        mod = 'Minecraft',
        name = 'Yellow Terracotta',
        url = 'https://mine' .. 'craft.wiki/w/Yellow_Terracotta',
        image = 'Yellow Terracotta.png'
    },
    ['minecraft:yellow_tulip'] = {
        mod = 'Minecraft',
        name = 'Yellow Tulip',
        url = 'https://mine' .. 'craft.wiki/w/Tulip',
        image = 'Yellow Tulip.png'
    },
    ['minecraft:yellow_wool'] = {
        mod = 'Minecraft',
        name = 'Yellow Wool',
        url = 'https://mine' .. 'craft.wiki/w/Yellow_Wool',
        image = 'Yellow Wool.png'
    },
    ['minecraft:zoglin_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Zoglin Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Zoglin_Spawn_Egg',
        image = 'Zoglin Spawn Egg.png'
    },
    ['minecraft:zombie_head'] = {
        mod = 'Minecraft',
        name = 'Zombie Head',
        url = 'https://mine' .. 'craft.wiki/w/Zombie_Head',
        image = 'Zombie Head.png'
    },
    ['minecraft:zombie_horse_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Zombie Horse Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Zombie_Horse_Spawn_Egg',
        image = 'Zombie Horse Spawn Egg.png'
    },
    ['minecraft:zombie_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Zombie Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Zombie_Spawn_Egg',
        image = 'Zombie Spawn Egg.png'
    },
    ['minecraft:zombie_villager_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Zombie Villager Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Zombie_Villager_Spawn_Egg',
        image = 'Zombie Villager Spawn Egg.png'
    },
    ['minecraft:zombified_piglin_spawn_egg'] = {
        mod = 'Minecraft',
        name = 'Zombified Piglin Spawn Egg',
        url = 'https://mine' .. 'craft.wiki/w/Zombified_Piglin_Spawn_Egg',
        image = 'Zombified Piglin Spawn Egg.png'
    },
}
