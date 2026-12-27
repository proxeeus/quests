-- Vasty Deep Water: she is in the palace by day and at the Vasty Inn by night (erudnext/Nolusia_Finharn.lua),
-- where she answers questions and takes the hand-ins.
function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Greetings, " .. e.other:GetName() .. "! Has Lanken sent you to see me? Are you a [visitor or citizen of Erudin]?");
	elseif(e.message:findi("visitor") or e.message:findi("citizen")) then
		e.self:Say("Then, remember, inside the palace walls, never speak the names of those defilers who have passed on. I shall be at the Vasty Inn later tonight. I can answer your questions there.");
	end
end

function event_trade(e)
	local item_lib = require("items");
	item_lib.return_items(e.self, e.other, e.trade);
end

-- END of FILE Zone:erudnint  ID:23000 -- Nolusia_Finharn
