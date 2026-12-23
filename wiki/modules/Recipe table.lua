local m = {}

-- Internationalization
local i18n = {
	-- Dependencies
	moduleSlot = [[Module:Inventory slot]],
	moduleUi = [[Module:UI]],
	
	-- Table headings
	headingDescription = 'Notes',
	headingIngredients = 'Ingredients',
	headingName = 'Name',
	headingRecipe = '[[%s]] recipe',
	headingRecipeFallback = 'Recipe',
	
	-- Ingredient separator
	separator = '&nbsp;+',
	setSeparator = '&nbsp;or&nbsp;',
	
	-- Table data description
	tableDescription = '%s recipes',
	tableDescriptionFallback = 'Recipes',
}

-- Global dependencies and constants
local slot = require( i18n.moduleSlot )
local prefixes = slot.i18n.prefixes
local suffixes = slot.i18n.suffixes
local itemDb = mw.loadData( [[Module:Inventory slot/Items]] )

-- Loops through the input and output args and parses them into a single table,
-- with alias reference data.
local function parseRecipeArgs( args, ingredientArgVals, outputArgs )
	local recipeArgs = {}
	local isOutputArg = {}
	for _, arg in pairs( ingredientArgVals ) do
		recipeArgs[arg] = args[arg]
	end
	for _, arg in pairs( outputArgs ) do
		recipeArgs[arg] = args[arg]
		isOutputArg[arg] = 1
	end
	
	local parsedFrameText = {}
	local parsedRecipeArgs = {}
	for arg, frameText in pairs( recipeArgs ) do
		if frameText then
			local randomise
			if isOutputArg[arg] then
				randomise = 'never'
			end
			
			local frames = not randomise and parsedFrameText[frameText]
			if not frames then
				frames = slot.parseFrameText( frameText, randomise, true )
				parsedFrameText[frameText] = frames
			end
			parsedRecipeArgs[arg] = frames
		end
	end
	
	return parsedRecipeArgs
end

-- Creates a link from an item ID, with any prefix moved outside.
-- Looks up the display name and link target in the Items database.
function m.itemLink( id, removePrefixes )
	local entry = itemDb[id] or {}
	local display = slot.getItemDisplayName( id )
	if removePrefixes then
		display = display
			:gsub( '^' .. prefixes.any .. ' ', '' )
			:gsub( '^' .. prefixes.matching .. ' ', '' )
			:gsub( '^%l', string.upper )
	end
	
	-- Search for and remove prefixes
	local prefix = ''
	for _, thisPrefix in pairs( prefixes ) do
		if display:find( '^' .. thisPrefix .. ' ' ) then
			prefix = thisPrefix .. ' '
			display = display:sub( #prefix + 1 )
			if display:find( '^' .. prefixes.unwaxed .. ' ' ) then
				prefix = prefix .. prefixes.unwaxed .. ' '
				display = display:sub( #prefixes.unwaxed + 1 )
			end
			break
		end
	end
	
	if entry.url then
		return table.concat{ prefix, '[', entry.url, ' ', display, ']' }
	elseif entry.link then
		return table.concat{ prefix, '[[', entry.link, '|', display, ']]' }
	else
		return table.concat{ prefix, '[[', display, '|', display, ']]' }
	end
end

-- Creates sets of unique items from a set of slots, using the original alias
-- name if available.
function m.makeItemSets( argVals, parsedArgs, listUnique )
	local usedItems = {}
	local function addItemToSet( items, frame, alias )
		if alias then
			frame = alias.frame
		end
		
		local id = frame.name
		if not usedItems[id] then
			usedItems[id] = true
			items[#items + 1] = frame
		end
		
		return alias and alias.length or 1
	end
	
	local uniqueItems, usedUniqueItems, addUniqueItems
	if listUnique then
		uniqueItems = {}
		usedUniqueItems = {}
		addUniqueItems = function(frames, frameStart, frameCount, alias)
			if alias then
				local uniqAliasName = alias.frame.name
				if not usedUniqueItems[uniqAliasName] then
					usedUniqueItems[uniqAliasName] = true
					uniqueItems[#uniqueItems+1] = uniqAliasName
				else
					return
				end
			end
			
			local frameEnd = frameStart
			if frameCount > 1 then
				frameEnd = frameStart + frameCount - 1
				if frameEnd > #frames then
					frameEnd = #frames
				end
			end
			
			for i = frameStart, frameEnd do
				local curFrame = frames[i]
				if curFrame.name then
					local uniqName = curFrame.name
					if not usedUniqueItems[uniqName] then
						usedUniqueItems[uniqName] = true
						uniqueItems[#uniqueItems+1] = uniqName
					end
				end
			end
		end
	else
		addUniqueItems = function() end
	end
	
	local itemSets = {}
	local i = 1
	for _, arg in ipairs( argVals ) do
		local frames = parsedArgs[arg]
		if frames then
			local items = {}
			local frameNum = 1
			while frameNum <= #frames do
				local frame = frames[frameNum]
				if frame[1] then
					local subframeNum = 1
					while subframeNum <= #frame do
						local subframe = frame[subframeNum]
						if subframe.name ~= '' then
							local alias = frame.aliasReference and frame.aliasReference[subframeNum]
							local aliasLength = addItemToSet( items, subframe, alias )
							addUniqueItems(frame, subframeNum, aliasLength, alias)
							subframeNum = subframeNum + aliasLength
						else
							subframeNum = subframeNum + 1
						end
					end
					frameNum = frameNum + 1
				elseif frame.name ~= '' then
					local alias = frames.aliasReference and frames.aliasReference[frameNum]
					local aliasLength = addItemToSet( items, frame, alias )
					addUniqueItems(frames, frameNum, aliasLength, alias)
					frameNum = frameNum + aliasLength
				else
					frameNum = frameNum + 1
				end
			end
			if #items > 0 then
				itemSets[i] = items
				i = i + 1
			end
		end
	end
	
	return itemSets, uniqueItems
end

-- Creates links for the name/ingredients columns out of item sets.
function m.makeItemLinks( itemSets, removePrefixes )
	local links = {}
	for i, itemSet in ipairs( itemSets ) do
		local linkSet = {}
		for i2, item in ipairs( itemSet ) do
			local id = item.name
			
			-- Create the link(s)
			local disjunctionA, disjunctionB = id:match("(.-) or (.+)")
			if disjunctionA then
				linkSet[i2] = m.itemLink( disjunctionA, removePrefixes ) .. i18n.setSeparator .. m.itemLink( disjunctionB, removePrefixes )
			else
				linkSet[i2] = m.itemLink( id, removePrefixes )
			end
		end
		links[i] = table.concat( linkSet, i18n.setSeparator .. '<br>' )
	end
	
	return table.concat( links, i18n.separator .. '<br>' )
end

-- Creates the table header.
function m.makeHeader(recipeSettings, recipeTypeOverride, class, showName, showDescription, multirow)
	class = class or ''
	
	local nameCell = ''
	if showName then
		nameCell = i18n.headingName .. '!!'
	end
	
	local descriptionCell = ''
	if showDescription then
		descriptionCell = '!!class="unsortable"|' .. i18n.headingDescription
	end
	
	local recipeAttribs = ''
	if multirow then
		class = 'sortable ' .. class
		recipeAttribs = 'class="unsortable"|'
	end
	
	local headingRecipe = i18n.headingRecipeFallback
	local tableDescription = i18n.tableDescriptionFallback
	if recipeTypeOverride ~= 'none' and recipeSettings.type then
		headingRecipe = string.format( i18n.headingRecipe, recipeTypeOverride or recipeSettings.type )
		tableDescription = string.format( i18n.tableDescription, recipeTypeOverride or recipeSettings.type )
	end
	
	local header = table.concat( {
		' {| class="wikitable collapsible ' .. class .. '" data-description="' .. tableDescription .. '"',
		'!' .. nameCell ..
		i18n.headingIngredients .. '!!' ..
		recipeAttribs .. headingRecipe ..
		descriptionCell
	}, '\n' )
	return header
end

function m.makeNameCell( name, itemSets )
	return name or m.makeItemLinks( itemSets, true )
end

function m.makeIngredientsCell( ingredients, itemSets )
	return ingredients or m.makeItemLinks( itemSets )
end

-- Main entry point: Creates the table.
function m.table( args, settings )
	local f = mw.getCurrentFrame()
	
	local multirow = f:callParserFunction( '#dplvar', 'recipetable-multirow' )
	if multirow == '' then
		multirow = nil
	end
	
	local showHead = args.head
	local showFoot = args.foot
	if multirow then
		showHead = nil
	elseif showHead and not showFoot then
		multirow = true
		f:callParserFunction( '#dplvar:set', 'recipetable-multirow', '1' )
	else
		showHead = true
		showFoot = true
	end
	
	local showName = args.showname
	local showDescription = args.showdescription
	if multirow then
		if showHead then
			showName = args.showname or '1'
			f:callParserFunction( '#dplvar:set', 'recipetable-name', showName, 'recipetable-description', showDescription )
		else
			showName = f:callParserFunction( '#dplvar', 'recipetable-name' )
			showDescription = f:callParserFunction( '#dplvar', 'recipetable-description' )
		end
	end
	if showName ~= '1' then
		showName = nil
	end
	if showDescription == '' then
		showDescription = nil
	end
	
	local out = {}
	
	if showHead then
		out[1] = m.makeHeader( settings, args.recipeType, args.class, showName, showDescription, multirow )
	end
	
	local ingredientArgVals = settings.ingredientArgs
	local outputArgs = settings.outputArgs
	
	local parsedRecipeArgs = args
	if not args.parsed then
		parsedRecipeArgs = parseRecipeArgs( args, ingredientArgVals, outputArgs )
	end
	
	local cells = {}
	
	local outputItemSets = m.makeItemSets( outputArgs, parsedRecipeArgs )
	if showName then
		cells[1] = '!' .. m.makeNameCell( args.name, outputItemSets )
	end
	
	local ingredientsItemSets = m.makeItemSets( ingredientArgVals, parsedRecipeArgs )
	cells[#cells + 1] = '|' .. m.makeIngredientsCell( args.ingredients, ingredientsItemSets )
	
	local funcUi = require( i18n.moduleUi )[settings.uiFunc]
	cells[#cells + 1] = '|style="padding:1px;text-align:center"|' .. funcUi(args)
	
	if showDescription then
		cells[#cells + 1] = '|' .. ( args.description or '' )
	end
	
	out[#out + 1] = table.concat( cells, '\n' )
	
	out[#out + 1] = showFoot and '|}' or ''
	if showFoot then
		f:callParserFunction( '#dplvar:set',
			'recipetable-multirow', '',
			'recipetable-name', '',
			'recipetable-description', ''
		)
	end
	
	return table.concat( out, '\n|-\n' ), ingredientsItemSets, outputItemSets
end

return m
