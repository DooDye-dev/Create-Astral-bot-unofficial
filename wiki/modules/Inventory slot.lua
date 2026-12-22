local p = {}

-- Internationalization data
local i18n = {
	-- Name formats for pages and files
	filename = 'Invicon $1',
	
	-- Dependencies
	moduleAliases = [[Module:Inventory slot/Aliases]],
	moduleRandom = [[Module:Random]],
	
	-- List of special prefixes which should be handled by
	-- other modules (such as being moved outside links)
	prefixes = {
		any = 'Any',
		matching = 'Matching',
		damaged = 'Damaged',
		unwaxed = 'Unwaxed',
	},
	
	-- List of suffixes that are usually stripped from links and tooltips
	suffixes = {
		rev = 'Revision %d+',
		be = 'BE',
		lce = 'LCE',
		sm = 'SM',
		damage = '%d+'
	},
}
p.i18n = i18n

-- Global dependencies and constants
local random = require( i18n.moduleRandom ).random
local aliases = mw.loadData( i18n.moduleAliases )
local itemDb = mw.loadData( [[Module:Inventory slot/Items]] )

local VANILLA_ICONS = 'https://static.wikia.nocookie.net/createastral/images/f/fc/Icons.png/revision/latest?cb=20261222185840&path-prefix=fr'
local APPLESKIN_ICONS = 'https://static.wikia.nocookie.net/createastral/images/2/23/AppleSkin_icons.png/revision/latest?cb=20261222173607&path-prefix=fr'
local pageName = mw.title.getCurrentTitle().text

-- Auxilliary functions --

-- Performs a simple recursive clone of a table's values.
local function cloneTable( origTable )
	local newTable = {}
	for k, v in pairs( origTable ) do
		if type( v ) == 'table' then
			v = cloneTable( v )
		end
		newTable[k] = v
	end
	return newTable
end

-- Merges a list, or inserts a string or table into a table,
-- depending on what the second argument happens to be
local function mergeList( parentTable, content )
	local i = #parentTable + 1
	if content[1] then
		for _, v in ipairs( content ) do
			parentTable[i] = v
			i = i + 1
		end
	else
		parentTable[i] = content
	end
end

local FOOD_SCALE = 2

local function foodSprite( url, u, v, size, extra )
	local s = FOOD_SCALE
	return string.format(
		'<span style="position:absolute;left:0;top:0;width:%dpx;height:%dpx;background-image:url(%s);background-size:%dpx %dpx;background-position:-%dpx -%dpx;image-rendering:pixelated;%s"></span>',
		size * s, size * s, url, 256 * s, 256 * s, u * s, v * s, extra or ''
	)
end

-- Reproduit le tooltip AppleSkin (faim + saturation) en HTML
local function makeFoodHtml( entry )
	local food = entry and entry.food
	if not food then
		return nil
	end
	local hunger = food.hunger
	local saturation = food.saturation
	local rotten = entry.rotten
	local s = FOOD_SCALE
	
	local hungerBars = math.ceil( math.abs( hunger ) / 2 )
	local hungerText
	if hungerBars > 10 then
		hungerText = 'x' .. ( ( hunger < 0 and -1 or 1 ) * hungerBars )
		hungerBars = 1
	end
	local shankMissingFull = rotten and 106 or 70
	local shankMissingPartial = shankMissingFull + 9
	local shankFull = rotten and 88 or 52
	local shankPartial = shankFull + 9
	
	local hungerHtml = {}
	for i = ( hungerBars - 1 ) * 2, 0, -2 do
		local parts = {
			foodSprite( VANILLA_ICONS, 16, 27, 9 ),
			foodSprite( VANILLA_ICONS, ( hunger - 1 == i ) and shankMissingPartial or shankMissingFull, 27, 9, 'opacity:0.25;' ),
		}
		if hunger > i then
			parts[#parts + 1] = foodSprite( VANILLA_ICONS, ( hunger - 1 == i ) and shankPartial or shankFull, 27, 9 )
		end
		hungerHtml[#hungerHtml + 1] = string.format(
			'<span style="position:relative;display:inline-block;width:%dpx;height:%dpx;">',
			9 * s, 9 * s
		) .. table.concat( parts ) .. '</span>'
	end
	if hungerText then
		hungerHtml[#hungerHtml + 1] = string.format( '<span style="font-size:75%%;color:#AAAAAA;">%s</span>', hungerText )
	end
	
	local saturationBars = math.ceil( math.abs( saturation ) / 2 )
	local saturationText
	if saturationBars > 10 or saturationBars == 0 then
		saturationText = 'x' .. ( ( saturation < 0 and -1 or 1 ) * saturationBars )
		saturationBars = 1
	end
	local satHtml = {}
	for i = ( saturationBars - 1 ) * 2, 0, -2 do
		local effective = ( math.abs( saturation ) - i ) / 2
		local faded = math.abs( saturation ) <= i
		local u = effective >= 1 and 21 or effective > 0.5 and 14 or effective > 0.25 and 7 or effective > 0 and 0 or 28
		local v = saturation >= 0 and 27 or 34
		satHtml[#satHtml + 1] = string.format(
			'<span style="display:inline-block;width:%dpx;height:%dpx;background-image:url(%s);background-size:%dpx %dpx;background-position:-%dpx -%dpx;image-rendering:pixelated;%s"></span>',
			7 * s, 7 * s, APPLESKIN_ICONS, 256 * s, 256 * s, u * s, v * s, faded and 'opacity:0.5;' or ''
		)
	end
	if saturationText then
		satHtml[#satHtml + 1] = string.format( '<span style="font-size:75%%;color:#AAAAAA;">%s</span>', saturationText )
	end
	
	return string.format( '<span style="display:block;line-height:%dpx;">', 9 * s ) .. table.concat( hungerHtml ) .. '</span>'
		.. string.format( '<span style="display:block;line-height:%dpx;margin-top:1px;">', 7 * s ) .. table.concat( satHtml ) .. '</span>'
end

-- Creates the HTML node for a given item.
local function makeItem( frame, args )
	local item = ( mw.html.create('span')
		:addClass('invslot-item')
		:addClass(args.imgclass)
		:cssText(args.imgstyle)
	)
	
	if (frame.name or '') == '' then
		return item
	end
	
	local title = frame.title or mw.text.trim( args.title or '' )
	local name = frame.name
	local num = frame.num
	local description = frame.text
	
	-- Split the extension out of the frame's name
	local extension
	if name:match('%.gif') or name:match('%.png') then
		extension = name:sub(-4)
		name = name:sub(0, -5)
	elseif name:match('%.webp') then
		extension = '.webp'
		name = name:sub(0, -6)
	else
		extension = '.png'
	end
	
	-- Strip suffixes out
	for _, suffix in pairs( i18n.suffixes ) do
		name = name:gsub( ' ' .. suffix .. '$', '' )
	end
	
	-- Items database lookup by official ID (namespace:item)
	local entry = itemDb[name] or {}
	local mod = entry.mod
	local displayName = entry.name or name
	
	local page = mod and (displayName .. ' - ' .. mod) or displayName
	
	local img = args.image or frame.image
	if not img or img == '' then
		img = page
	end
	if not img:match('%.[a-zA-Z]+$') then
		img = img .. extension
	end
	
	local link = args.link or frame.link
	if not link or link == '' then
		local lookupName = name:gsub('^' .. i18n.prefixes.damaged .. ' ', '')
		if entry.url then
			link = entry.url
		elseif entry.link then
			link = entry.link
		else
			link = displayName
		end
	else
		link = link:gsub('^' .. i18n.prefixes.damaged .. ' ', '')
	end
	
	if link and link:lower() == 'none' then
		link = nil
	end
	if link and not link:match('^https?://') and link:gsub('^%l', string.upper) == pageName then
		link = nil
	end
	
	-- Tooltip titles
	local formattedTitle
	local plainTitle
	if title == '' then
		plainTitle = displayName
	elseif title:lower() ~= 'none' then
		plainTitle = title:gsub( '\\\\', '&#92;' ):gsub( '\\&', '&#38;' )
		
		local formatPatterns = {'&[0-9a-jl-qs-vyzr]', '&#%x%x%x%x%x%x', '&$%x%x%x'}
		for _, formatPattern in ipairs( formatPatterns ) do
			if plainTitle:match( formatPattern ) then
				formattedTitle = title
				plainTitle = plainTitle:gsub( formatPattern, '' )
			end
		end
		
		if plainTitle == '' then
			plainTitle = displayName
		else
			plainTitle = plainTitle:gsub( '&#92;', '\\' ):gsub( '&#38;', '&' )
		end
	elseif link then
		formattedTitle = ''
	end
	
	local foodHtml = makeFoodHtml( entry )
	
	-- KubeJS tooltip lines stored in the Items database
	local kubeTooltip = entry.kubeTooltip
	if kubeTooltip then
		-- Convert '/' line separators to HTML <br> and force tooltip display
		local htmlLines = {}
		for line in kubeTooltip:gmatch( '([^/]+)' ) do
			htmlLines[#htmlLines + 1] = line
		end
		local kubeHtml = table.concat( htmlLines, '<br>' )
		foodHtml = (foodHtml or '') .. kubeHtml
	end
	
	-- Jade : mod name in blue italic at the end of the tooltip
	local hasTooltip = ( formattedTitle ~= nil and formattedTitle ~= '' )
		or description ~= nil or foodHtml ~= nil
	if hasTooltip and mod then
		local modLine = '&9&o' .. mod
		description = description and ( description .. '/' .. modLine ) or modLine
	end
	
	item:attr{
		['data-minetip-title'] = formattedTitle,
		['data-minetip-text'] = description,
		['data-minetip-html'] = foodHtml
	}
	
	local escapedTitle = ( plainTitle or '' ):gsub( '&', '&#38;' )
	
	local altText = img .. ': Inventory sprite for ' .. displayName .. ' in Minecraft as shown in-game'
	if link then
		altText = altText .. ' linking to ' .. link
	end
	if formattedTitle or plainTitle or link then
		altText = altText .. ' with description: ' .. ( formattedTitle or plainTitle or link )
		if description then
			altText = altText .. ' ' .. description:gsub( '/', ' ' )
		end
		altText = altText:gsub( '&[0-9a-jl-qs-wr]', '' )
	end
	
	item:addClass( 'invslot-item-image' )
		:wikitext( '[[File:', img, '|32x32px|link=', link or '', '|alt=', altText, '|', escapedTitle, ']]' )
	
	-- Add the stack number, if present in 2-999 range
	if num and num > 1 and num < 1000 then
		local isExternal = link and link:match('^https?://')
		if link then
			if isExternal then
				item:wikitext( '[', link, ' ' )
			else
				item:wikitext( '[[', link, '|' )
			end
		end
		local number = item
			:tag( 'span' )
				:addClass( 'invslot-stacksize' )
				:attr{ title = plainTitle }
				:wikitext( num )
		if args.numstyle then
			number:cssText( args.numstyle )
		end
		if link then
			if isExternal then
				item:wikitext( ']' )
			else
				item:wikitext( ']]' )
			end
		end
	end
	
	return item
end

-- Publicly available functions --

function p.slot( f )
	local args = f.args or f
	if f == mw.getCurrentFrame() and args[1] == nil then
		args = f:getParent().args
	end
	
	if not args.parsed then
		args[1] = mw.text.trim( args[1] or '' )
	end
	
	local frames
	if args.parsed then
		frames = args[1]
	elseif args[1] ~= '' then
		local randomise = args.class == 'invslot-large' and 'never' or nil
		frames = p.parseFrameText( args[1], randomise, false )
	end
	
	local body = mw.html.create( 'span' ):addClass( 'invslot' ):css{ ['vertical-align'] = args.align }
	
	if ( args.default or '' ) ~= '' then
		body:addClass( 'invslot-default-' .. string.lower( args.default ):gsub( ' ', '-' ) )
	end
	
	body:addClass( args.class )
	body:cssText( args.style )
	
	if not frames or #frames == 0 then
		return tostring( body )
	end
	
	local activeFrame = 0
	if #frames > 1 then
		body:addClass( 'animated' )
		activeFrame = frames.randomise == true and random( 2, #frames ) or 1
	end
	
	for i, frame in ipairs( frames ) do
		local item
		if frame[1] then
			item = body:tag( 'span' ):addClass( 'animated-subframe' )
			
			local subActiveFrame = frame.randomise == true and random( 2, #frame ) or 1
			
			for sI, sFrame in ipairs( frame ) do
				local sItem = makeItem( sFrame, args )
				item:node( sItem )
				
				if sI == subActiveFrame then
					sItem:addClass( 'animated-active' )
				end
			end
		else
			item = makeItem( frame, args )
			body:node( item )
		end
		
		if i == activeFrame then
			item:addClass( 'animated-active' )
		end
	end
	
	return tostring( body )
end

function p.splitOnUnenclosedSemicolons(text)
	local semicolon, lbrace, rbrace = (";[]"):byte(1, 3)
	local nesting = false
	local splitStart = 1
	local frameIndex = 1
	local frames = {}
	
	for index = 1, text:len() do
		local byte = text:byte(index)
		if byte == semicolon and not nesting then
			frames[frameIndex] = text:sub(splitStart, index - 1)
			frameIndex = frameIndex + 1
			splitStart = index + 1
		elseif byte == lbrace then
			assert(not nesting, "Excessive square brackets found")
			nesting = true
		elseif byte == rbrace then
			assert(nesting, "Unbalanced square brackets found")
			nesting = false
		end
	end
	assert(not nesting, "Unbalanced square brackets found")
	frames[frameIndex] = text:sub(splitStart, text:len())
	
	for index = 1, #frames do
		frames[index] = (frames[index]:gsub("^%s+", ""):gsub("%s+$", ""))
	end
	
	return frames
end

function p.parseFrameText( framesText, randomise, aliasReference )
	local frames = { randomise = randomise }
	local subframes = {}
	local subframe
	local expandedAliases
	
	local splitFrames = p.splitOnUnenclosedSemicolons( framesText )
	
	for i, frameText in ipairs( splitFrames ) do
		frameText = frameText:gsub( '^%s*{%s*', function()
			subframe = true
			return ''
		end )
		
		if subframe then
			frameText = frameText:gsub( '%s*}%s*$', function()
				subframe = 'last'
				return ''
			end )
		end
		
		local frame = p.makeFrame( frameText )
		
		local newFrame = frame
		if aliases then
			local id = frame.name
			local alias = aliases[id]
			if alias then
				newFrame = p.getAlias( alias, frame )
				
				if aliasReference then
					local curFrame = #frames + 1
					local aliasData = { frame = frame, length = #newFrame }
					if subframe then
						if not subframes.aliasReference then
							subframes.aliasReference = {}
						end
						subframes.aliasReference[#subframes + 1] = aliasData
					else
						if not expandedAliases then
							expandedAliases = {}
						end
						expandedAliases[curFrame] = aliasData
					end
				end
			end
		end
		
		if subframe then
			mergeList( subframes, newFrame )
			
			if frames.randomise ~= 'never' and subframes.randomise == nil and
				frame.name:match( '^' .. i18n.prefixes.any .. ' ' )
			then
				subframes.randomise = true
			else
				subframes.randomise = false
			end
			
			if frames.randomise ~= 'never' then
				frames.randomise = false
			end
			if subframe == 'last' then
				if #subframes == 1 or #splitFrames == i and #frames == 0 then
					local lastFrame = #frames
					mergeList( frames, subframes )
					
					if #splitFrames == 1 then
						frames.randomise = subframes.randomise
					end
					
					if aliasReference and subframes.aliasReference then
						if not expandedAliases then
							expandedAliases = {}
						end
						for i, aliasRefData in pairs(subframes.aliasReference) do
							expandedAliases[lastFrame + i] = aliasRefData
						end
					end
				else
					table.insert( frames, subframes )
				end
				
				subframes = {}
				subframe = nil
			end
		else
			if frames.randomise ~= 'never' and frame.name:match( '^' .. i18n.prefixes.any .. ' ' ) then
				frames.randomise = true
			else
				frames.randomise = false
			end
			
			mergeList( frames, newFrame )
		end
	end
	
	frames.aliasReference = expandedAliases
	
	return frames
end

function p.getAlias( aliasFrames, parentFrame )
	if type( aliasFrames ) == 'string' then
		local expandedFrame = mw.clone( parentFrame )
		expandedFrame.name = aliasFrames
		return { expandedFrame }
	end
	
	if aliasFrames.name then
		aliasFrames = { aliasFrames }
	end
	
	local expandedFrames = {}
	for i, aliasFrame in ipairs( aliasFrames ) do
		local expandedFrame
		if type( aliasFrame ) == 'string' then
			expandedFrame = { name = aliasFrame }
		else
			expandedFrame = cloneTable( aliasFrame )
		end
		
		expandedFrame.title = parentFrame.title or expandedFrame.title
		expandedFrame.num = parentFrame.num or expandedFrame.num
		expandedFrame.text = parentFrame.text or expandedFrame.text
		
		expandedFrames[i] = expandedFrame
	end
	
	return expandedFrames
end

function p.stringifyFrame( frame )
	if not frame.name then
		return ''
	end
	return string.format(
		'[%s]%s,%s[%s]',
		frame.title or '',
		frame.name,
		frame.num or '',
		frame.text or ''
	)
end

function p.stringifyFrames( frames )
	for i, frame in ipairs( frames ) do
		if frame[1] then
			frames[i] = '{' .. p.stringifyFrames( frame ) .. '}'
		else
			frames[i] = p.stringifyFrame( frame )
		end
	end
	return table.concat( frames, ';' )
end

-- Converts the frame text into a frame object
-- Full syntax: [Title]Name,Number[Text]
-- Name is the official item ID (namespace:item), e.g. minecraft:apple
function p.makeFrame( frameText )
	if not frameText:match( '[%[:,]' ) then
		return {
			name = mw.text.trim( frameText ),
		}
	end
	
	local frame = {}
	
	-- Title
	local title, rest = frameText:match( '^%s*%[([^%]]*)%]%s*(.*)' )
	if title then
		frame.title = title
		frameText = rest
	end
	
	-- Additional tooltip text
	local rest, text = frameText:match( '([^%]]*)%s*%[([^%]]*)%]%s*$' )
	if text then
		frame.text = text
		frameText = rest
	end
	
	-- Name and stack size
	local name, num = frameText:match('(.*),%s*(%d+)')
	if num then
		frame.name = mw.text.trim(name)
		frame.num = math.floor(num)
		if frame.num < 2 then
			frame.num = nil
		end
	else
		frame.name = mw.text.trim(frameText)
	end
	
	return frame
end

return p
