-- The Bread Shipment (Feerrott). Text, coin and the first two factions are from the P99 wiki.
function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Huh? Oh hi. Weeze got a [problem] here. It not gud.");
	elseif(e.message:findi("problem")) then
		e.self:Say("Da problem is dat weeze running low on sum kinds of foods. Weeze low on [muffins] and weeze also low on [loaves of bread]. Tink you can help us?");
	elseif(e.message:findi("bread") or e.message:findi("loaves")) then
		e.self:Say("You go to Plains of Karana. You look for Jarlen Meadowgreen. You tells him dat you there to get Bread Loaves for us. Weeze pay you when you get back. Tanks.");
	end
end

function event_trade(e)
	local item_lib = require("items");

	if(item_lib.check_turn_in(e.trade, {item1 = 1838})) then -- Bag of Bread Loaves, from Jarlen Meadowgreen
		e.self:Say("You nice for getting bread loaves for us. You take some money. Weeze happy now dat weeze got more bread for sale. You maybe check back later if weeze run out of bread again.");
		e.other:Ding();
		e.other:Faction(338,4,0); -- Merchants of Oggok
		e.other:Faction(228,3,0); -- Clurg
		e.other:Faction(337,1,0); -- Oggok Guards, the wiki gives no amount
		e.other:AddEXP(35000); -- the wiki's newer reports: 1.5% of level 21, 1% of level 24
		e.other:GiveCash(0,0,math.random(0,9),math.random(1,3));
	end
	item_lib.return_items(e.self, e.other, e.trade)
end

-- END of FILE Zone:feerrott  ID:47145 -- Innkeep_Morpa
