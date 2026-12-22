-- ============================================================================
-- Module:Inventory slot/Items — Base centrale des items
-- Clés = IDs officiels (namespace:item)
--
-- Champs :
--   mod         : nom du mod affiché en bleu italique dans le tooltip Jade
--   food        : { hunger = number, saturation = number } pour AppleSkin
--   rotten      : true pour les barres « pourries » d'AppleSkin
--   kubeTooltip : tableau de lignes de tooltip KubeJS
--   url         : lien externe, prioritaire sur link
--   link        : page locale custom ; défaut : page déduite de l'ID
--   image       : fichier image custom unique
--   images      : tableau de fichiers pour l'animation des frames
--   showTooltip : true pour forcer l'affichage du tooltip
--
-- Le nom affiché est déduit de l'ID : createastral:swift_andesite
-- devient « Swift Andesite ». Les codes couleur Minecraft sont conservés.
-- ============================================================================

return {
    -- === Item vanilla ===
    -- ['minecraft:apple'] = {
    --     mod = 'Minecraft',
    --     food = { hunger = 4, saturation = 2.4 },
    -- },

    -- === Item vanilla avec effet néfaste + tooltip KubeJS ===
    -- ['minecraft:rotten_flesh'] = {
    --     mod = 'Minecraft',
    --     food = { hunger = 4, saturation = 0.8 },
    --     rotten = true,
    --     kubeTooltip = { '&aCan be smelted into leather.' },
    -- },

    -- === Item moddé Create Astral ===
    -- ['createastral:swift_andesite'] = {
    --     mod = 'Create Astral',
    --     kubeTooltip = { '&aPlace below a block to grant it a speed boost…' },
    -- },

    -- === Exception de lien (URL externe) ===
    -- ['createastral:copper_chain'] = {
    --     mod = 'Create Astral',
    --     url = 'https://minecraft.wiki/w/Copper_chain',
    -- },

    -- === Page locale custom (redirection) ===
    -- ['minecraft:iron_chain'] = {
    --     mod = 'Minecraft',
    --     link = 'Chain',
    -- },

    -- === Image custom unique ===
    -- ['createastral:some_item'] = {
    --     mod = 'Create Astral',
    --     image = 'Custom_File_Name',
    -- },

    -- === Animation d'images (frames qui défilent) ===
    -- ['createastral:clock'] = {
    --     mod = 'Create Astral',
    --     images = { 'Clock_1', 'Clock_2', 'Clock_3' },
    -- },

    -- === Forcer l'affichage du tooltip ===
    -- ['minecraft:oak_planks'] = {
    --     mod = 'Minecraft',
    --     showTooltip = true,
    -- },
}
