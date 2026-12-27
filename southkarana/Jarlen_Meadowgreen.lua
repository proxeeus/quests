-- Sells the bread for all the Bread Shipment quests. Text from the P99 wiki.
function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Hello there stranger! What brings you here?");
	elseif(e.message:findi("bread")) then
		e.self:Say("So, ya want some of my bread is that it? Well, you've come to the right place I'd say. My brothers told me the market was ripe for that sort of thing so I decided to move on over here. Anyway, hand over two gold pieces and I'll give ya a sack of bread made by me own two hands.");
	end
end

function event_trade(e)
	local item_lib = require("items");

	if(item_lib.check_turn_in(e.trade, {gold = 2})) then
		e.other:SummonItem(1838); -- Bag of Bread Loaves
	end
	item_lib.return_items(e.self, e.other, e.trade)
end

-- END of FILE Zone:southkarana  ID:14170 -- Jarlen_Meadowgreen
