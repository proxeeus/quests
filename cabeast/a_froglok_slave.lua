-- a froglok slave (cabeast, npc 106007): Trooper Scale Pauldron step.
-- Grayish Liquid 14799 becomes Froglok Goo 14805. The wiki says the player must con indifferent or better.

function event_trade(e)
	local item_lib = require("items");

	if e.other:GetFaction(e.self) <= 5 and item_lib.check_turn_in(e.trade, {item1 = 14799}) then
		e.self:Emote("takes the vial, hands shaking as he looks upon you fearfully. It then gulps down what it assumes to be a beverage. After a moment, it clutches at its throat and tries to scream, only able to muster a weak gurgle as its flesh is reduced to liquid. In seconds all that is left is a puddle of greenish goo which you quickly collect.");
		e.other:SummonItem(14805); -- Froglok Goo
		e.other:Ding();
		eq.depop_with_timer();
		return;
	end
	item_lib.return_items(e.self, e.other, e.trade);
end
