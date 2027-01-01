function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("May the blessings of the Rainkeeper protect you in your travels. I am Kasine Paegra, keeper of the [Order of Thunder] medallions.");
	elseif(e.message:findi("order of thunder")) then
		e.self:Say("The Order of Thunder is the medal awarded to a Knight of Thunder who has proven himself superior to the average warrior. All knights and priests of Thunder have one, save for the youngest members. Along with the medal comes great respect. You might say the wearer becomes more charismatic. Should you find one, please return it to Kasine Paegra, unless told otherwise.");
	elseif(e.message:findi("enchant")) then
		e.self:Say("I am ordered to only enchant the spell when I have both Bonethunder and 500 gold coins.");
	end
end

function event_trade(e)
	local item_lib = require("items");

	if(e.other:GetFaction(e.self) <= 5 and item_lib.check_turn_in(e.trade, {item1 = 13288})) then -- Order of Thunder, indifferent or better
		e.self:Say("You have returned an Order of Thunder which has been drained of all its power. I wonder how this could have happened. No doubt evil is behind this. Thank you for its return. I give you the blessings of Karana. Go and serve the Rainkeeper.");
		e.other:Ding();
		e.other:Faction(280,5,0); -- Knights of Thunder
		e.other:Faction(341,5,0); -- Priests of Life
		e.other:Faction(262,5,0); -- Guards of Qeynos
		e.other:Faction(221,-7,0); -- Bloodsabers
		e.self:CastSpell(200, e.other:GetID()); -- Minor Healing
	elseif(item_lib.check_turn_in(e.trade, {item1 = 6358, gold = 500})) then
		e.self:Say("The Rainkeeper has bestowed this weapon with power once more. Take it and defend our temple.");
		e.other:SummonItem(6358); -- Bonethunder Staff
	end
	item_lib.return_items(e.self, e.other, e.trade)
end

-- END of FILE Zone:qeynos  ID:1054 -- Kasine_Paegra