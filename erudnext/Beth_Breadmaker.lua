-- The Bread Shipment (Erudin): text, factions and coin from the P99 wiki. Jarlen Meadowgreen in South Karana sells the bread.
-- The wiki gives no faction amounts: 5 each is a choice. It gives the exp as about 2% of level 19, which is 20,540: 31000 becomes
-- about 20,600 with Character:ExpMultiplier 0.5 and Erudin's zone multiplier 1.33.
-- [can bake] starts the muffin quest, which doesn't exist here yet, so it has no answer.
function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Hi " .. e.other:GetName() .. ". Times are tough these days. I am finding myself running short on baked goods lately. Would you be [willing to help] me out?");
	elseif(e.message:findi("willing to help")) then
		e.self:Say("You'd help me? Oh, you are such a dear! Well, there are two ways you can help me and my little business. If you [can bake] you can make me some muffins so I don't run out. Otherwise, you [can travel] a little way for me and pick up some bread.");
	elseif(e.message:findi("can travel")) then
		e.self:Say("How nice of you! There is a man who lives in the plains to the south. I believe his name is Jarlen Meadowgreen. I guess the plague hasn't hit that area too hard. Anyway, he's a talented baker and makes some delicious bread. Just let him know that you want a bag and bread loaves.");
	end
end

function event_trade(e)
	local item_lib = require("items");

	if(item_lib.check_turn_in(e.trade, {item1 = 1838})) then -- Bag of Bread Loaves
		e.self:Say("Oh, wonderful fresh bread! Thank you for making the trip, that is such a long way. Here, I hope this covers your travel expenses. You have my deepest thanks.");
		e.other:Ding();
		e.other:Faction(289,5,0); -- Merchants of Erudin
		e.other:Faction(266,5,0); -- High Council of Erudin
		e.other:Faction(267,5,0); -- High Guard of Erudin
		e.other:AddEXP(31000);
		e.other:GiveCash(0,0,7,1);
	end
	item_lib.return_items(e.self, e.other, e.trade);
end

-- END of FILE Zone:erudnext  ID:24059 -- Beth_Breadmaker
