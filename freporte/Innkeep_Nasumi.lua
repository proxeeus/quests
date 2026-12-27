-- The Bread Shipment (East Freeport): text, factions and coin from the P99 wiki.
-- The wiki gives no faction amounts and no exp for her: the amounts are those of a similar muffin quest, the exp is an estimate.
-- [can bake] starts the muffin quest, which doesn't exist here yet, so it has no answer.
function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Hi " .. e.other:GetName() .. ". Times are tough these days. We are finding ourselves running short on baked goods lately. Would you be [willing to help] us out?");
	elseif(e.message:findi("willing to help")) then
		e.self:Say("You'd help us? Oh, you are such a dear! Well, there are two ways you can help us and our little business. If you [can bake] you can make us some muffins so we don't run out. Otherwise, you [can travel] a little way for us and pick up some bread.");
	elseif(e.message:findi("can travel")) then
		e.self:Say("How nice of you! There is a man who lives in the plains to the south. I believe his name is Jarlen Meadowgreen. I guess the plague hasn't hit that area too hard. Anyway, he's a talented baker and makes some delicious bread. Just let him know that you want a bag of bread loaves.");
	end
end

function event_trade(e)
	local item_lib = require("items");

	if(item_lib.check_turn_in(e.trade, {item1 = 1838})) then -- Bag of Bread Loaves
		e.self:Say("Oh, wonderful fresh bread! Thank you for making the trip, that is such a long way. Here, I hope this covers your travel expenses. You have my deepest thanks.");
		e.other:Ding();
		e.other:Faction(291,1,0); -- Merchants of Qeynos
		e.other:Faction(229,2,0); -- Coalition of Tradefolk
		e.other:Faction(281,2,0); -- Knights of Truth
		e.other:Faction(336,2,0); -- Coalition of Tradefolk Underground
		e.other:AddEXP(115000);
		e.other:GiveCash(0,0,2,3);
	end
	item_lib.return_items(e.self, e.other, e.trade)
end

-- END of FILE Zone:freporte  ID:10058 -- Innkeep_Nasumi
