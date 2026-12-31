function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Errr? What you say to Urrrkath? Ah. Hello to you as well, furrrless type person. Would you do Urrrkath a [favor]?");
	elseif(e.message:findi("favor")) then
		e.self:Say("Grrreatful I am that you would think to do this for me. I am in need of a special leaf, called a [Sylvani Leaf], if you could brrrring it to me I would rrreward you verrrry well.");
	elseif(e.message:findi("sylvani leaf")) then
		e.self:Say("They say that the leaf only exists in a small forrrrest farrrrr frrrrom ourrrrr island.");
	end
end

function event_trade(e)
	local item_lib = require("items");

	-- Sylvani Leaf, indifferent or better
	if(e.other:GetFaction(e.self) <= 5 and item_lib.check_turn_in(e.trade, {item1 = 1155})) then
		e.self:Say("Excellent!! I can't believe you found it. Herrre is the rrrreward I promised you.");
		e.other:SummonItem(2045); -- Worn Leather Shoulderpads
		e.other:Ding();
		e.other:Faction(382,15,0); -- Kerra Isle
	end
	item_lib.return_items(e.self, e.other, e.trade)
end

function event_combat(e)
	if e.joined then
		e.self:Say("Rrr!  Kejaan guide my claws!  You disturrrb our peace no more!");
	end
end
