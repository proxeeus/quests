-- The Bread Shipment (Halas): text, factions and coin from the P99 wiki. The wiki gives no faction amounts: they are those of her
-- muffin quest. The exp is about 1% of level 20.
-- [can bake] starts the muffin quest, which doesn't exist here yet, so it has no answer.
function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Hello there, " .. e.other:GetName() .. ". I'm afraid times are getting tough. The plague has hindered our ability to restock food, and I am finding myself running short on baked goods lately. Would you be [willing to help] me out?");
	elseif(e.message:findi("willing to help")) then
		e.self:Say("Excellent! There are two ways you can help me. If you [can bake] you can make me some muffins so I don't run out. Or you [can travel] a ways for me and pick up some bread.");
	elseif(e.message:findi("can travel")) then
		e.self:Say("Good! Now there is a man who lives in the plains to the south. He goes by Jarlen Meadowgreen. He is a respected baker and makes some good quality bread. Just let him know that you want a bag of bread loaves.");
	end
end

function event_trade(e)
	local item_lib = require("items");
	if(item_lib.check_turn_in(e.trade, {item1 = 1838})) then	-- Bag of Bread Loaves
		e.self:Say("Fresh bread! Thank you so much, I will put this on the shelves straightaway. Here is your payment as promised.");
		e.other:Ding();
		e.other:Faction(328,2);			-- Merchants of Halas
		e.other:Faction(320,1);			-- Wolves of the North
		e.other:Faction(327,1);			-- Shamen of Justice
		e.other:AddEXP(22800);
		e.other:GiveCash(0,0,0,math.random(1,3));
	end
	item_lib.return_items(e.self, e.other, e.trade)
end

-------------------------------------------------------------------------------------------------
-- Converted to .lua using MATLAB converter written by Stryd and manual edits by Speedz
-- Find/replace data for .pl --> .lua conversions provided by Speedz, Stryd, Sorvani and Robregen
-------------------------------------------------------------------------------------------------
