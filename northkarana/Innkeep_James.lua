-- The Bread Shipment (N Karana) and Fresh Baked Muffins: text, factions and coin from the P99 wiki.
-- The wiki gives the faction amounts for the muffins only; the bread uses the same. Exp: 36000 is its 1.5 to 2% of level 19,
-- the muffins pay what Karn Tassen pays. His answer about the muffin supply is Karn's. [know] has no answer on the wiki.
function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("I knew this would happen. Food is becoming so scarce that I'm starting to run out of stock. You wouldn't happen to [be a baker] yourself or maybe you [know] someone who bakes?");
	elseif(e.message:findi("muffin supply")) then
		e.self:Say("Thanks, you're a pal. Take this crate and fill it with muffins, then seal it up and bring the Full Muffin Crate back to me. Don't go trying to pass off that store bought stuff on me either, I need fresh baked muffins. The ones in the stores are already too old and will get moldy too fast, so I don't want those.");
		e.other:SummonItem(17881); -- Muffin Crate
	elseif(e.message:findi("bread")) then
		e.self:Say("There is a guy that lives in the plains to the south. I guess the plague hasn't hit that area too bad. Anyway, he's one heck of a baker and makes some quality bread. Go look him up and tell him you want a bag of bread loaves. He's one of those fellas that goes by the name of Meadowgreen.");
	elseif(e.message:findi("baker")) then
		e.self:Say("Well good! Maybe you can help me restock. If you are a baker, you could help me out by restocking my [muffin supply]. Or if you don't mind a little travel, you can pick up a [shipment of bread] for me.");
	end
end

local function reward(e, exp)
	e.other:Ding();
	e.other:Faction(291,2,0); -- Merchants of Qeynos
	e.other:Faction(223,-1,0); -- Circle of Unseen Hands
	e.other:Faction(219,1,0); -- Antonius Bayle
	e.other:Faction(229,1,0); -- Coalition of Tradefolk
	e.other:Faction(262,1,0); -- Guards of Qeynos
	e.other:AddEXP(exp);
end

function event_trade(e)
	local item_lib = require("items");

	if(item_lib.check_turn_in(e.trade, {item1 = 1838})) then -- Bag of Bread Loaves, from Jarlen Meadowgreen
		e.self:Say("Thanks for running that errand for me, you are a life saver. I hate having to turn folks away like that. Here is your payment and you have my deepest thanks.");
		reward(e, 36000);
		e.other:GiveCash(0,0,0,math.random(1,3));
	elseif(item_lib.check_turn_in(e.trade, {item1 = 1839})) then -- Full Muffin Crate
		e.self:Say("Ah, praise Karana! These muffins look good enough to eat, har har har! Here is your payment and you have my deepest gratitude. We have to stick together in these times of turmoil you know.");
		reward(e, 22800);
		e.other:GiveCash(0,0,8,0);
	end
	item_lib.return_items(e.self, e.other, e.trade)
end

-- END of FILE Zone:northkarana  ID:13074 -- Innkeep_James
