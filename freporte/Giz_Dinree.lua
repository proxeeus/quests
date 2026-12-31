function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Excuse me! I came here in hopes of being alone!");
	elseif(e.message:findi("sent by tani")) then
		e.self:Say("You're a new rogue, then! Your mission is to kill the young daughter of the owner of the Seafarer's Roost. Wait for the right time. Why? You don't need to know. Do it and return Lyda's head to Tani in Neriak. I hope you can make it back to Neriak alive. Good hunting!");
	end
end

function event_trade(e)
	local item_lib = require("items");
	-- The Rogue Take: Eolorn J`Axx's Letter To Giz. The wiki only gives the sense of her answer.
	if(item_lib.check_turn_in(e.trade, {item1 = 18844})) then
		e.self:Say("So Eolorn sent you for the take. It is in a strongbox. The last courier was killed by sharks before he could deliver it. Swim out from the shore and look for it on the bottom. And watch out for the shark.");
	end
	item_lib.return_items(e.self, e.other, e.trade)
end
