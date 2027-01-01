function event_say(e)

	local tax = eq.get_qglobals(e.other);
	
	if(e.message:findi("hail")) then
		e.self:Say(string.format("Hi %s. Times are tough these days. It looks like Karn's fears have come to pass. We are finding ourselves running short on baked goods lately. Would you be [willing to help] us out?",e.other:GetName()));
	elseif(e.message:findi("willing to help")) then
		e.self:Say("You'd help us? Oh, you are such a dear! Well, there are two ways you can help us and our little business. If you [can bake] you can make us some muffins so we don't run out. Otherwise, you [can travel] a little way for us and pick up some bread.");
	elseif(e.message:findi("can bake")) then
		e.self:Say("A free lance baker, well that is nice. Here. Take this crate and make some of your muffins. Bring the Full Muffin Crate back to me when you are done. I'll pay you the same as we pay our regular suppliers. Make sure you bake them fresh yourself, we only sell quality muffins here.");
		e.other:SummonItem(17881); -- Muffin Crate
	elseif(e.message:findi("can travel")) then
		-- the wiki has no exact text here, only that she sends the player to Jarlen Meadowgreen in South Karana
		e.self:Say("There is a man that lives in the plains to the south, Jarlen Meadowgreen. He makes some quality bread. Tell him you want a bag of bread loaves.");
	elseif(e.message:findi("tax collection") and tax.tax_collection ~= nil) then
		e.self:Say(string.format("Oh dear. We had forgotten about those pesky taxes. Here you go, %s. Sorry you had to come collect them. We will try to be on time from now on.",e.other:GetName()));
		e.other:SummonItem(13179);
		e.other:Faction(291,-10,0);
	end
	
end

-- Factions of the wiki; it gives the amounts for the muffins only, the bread uses the same.
local function reward(e, merchants, exp)
	e.other:Ding();
	e.other:Faction(291,merchants,0); -- Merchants of Qeynos
	e.other:Faction(229,1,0); -- Coalition of Tradefolk
	e.other:Faction(219,1,0); -- Antonius Bayle
	e.other:Faction(262,1,0); -- Guards of Qeynos
	e.other:Faction(223,-1,0); -- Circle of Unseen Hands
	e.other:AddEXP(exp);
end

function event_trade(e)

	local item_lib =require("items");

	if(item_lib.check_turn_in(e.trade, {item1 = 1839})) then -- Full Muffin Crate
		e.self:Say("Oh my! Smell those muffins, fresh from the oven and ready to serve! They look delicious dear. Here is some money for your trouble.");
		reward(e, 5, 22800);
		e.other:GiveCash(0,0,6,0);
	elseif(item_lib.check_turn_in(e.trade, {item1 = 1838})) then -- Bag of Bread Loaves, from Jarlen Meadowgreen
		e.self:Say("Ah finally, fresh bread! All right let me get this on the shelves right away. Here is your payment.");
		reward(e, 2, 40000); -- 1.5 to 2% of level 20 on the wiki
		e.other:GiveCash(0,0,0,1);
	end
	item_lib.return_items(e.self, e.other, e.trade)
	
end
