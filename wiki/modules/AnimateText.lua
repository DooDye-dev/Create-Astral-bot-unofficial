local p = {}
function p.animate( f )
	local args = f
	if f == mw.getCurrentFrame() then
		args = f:getParent().args
	end
	
	local text = {}
	local rows = args[1]
	if type(rows) ~= "table" then
		rows = mw.text.split(rows, '%s*,,%s*')
	end
	for _, row in ipairs(rows) do
		if row == '' then
			table.insert( text, '<span><br></span>' )
		else
			table.insert( text, '<span>' .. row .. '</span>' )
		end
	end
	text[1] = text[1]:gsub( '^<span>', '<span class="animated-active">' )
	
	return '<span class="animated">' .. table.concat( text ) .. '</span>'
end
return p