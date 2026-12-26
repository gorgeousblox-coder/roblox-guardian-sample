local Util = {}
function Util.clamp(n, a, b)
	if n < a then return a elseif n > b then return b end
	return n
end
return Util
