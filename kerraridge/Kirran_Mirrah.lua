-- Cat Courier (Paineel): he takes Antus Shelbra's sealed bag, hands over the head in it and attacks.
function event_trade(e)
	local item_lib = require("items");

	if(item_lib.check_turn_in(e.trade, {item1 = 9968})) then -- Smelly Sealed Bag
		e.self:Say("Ahhhhhhhh! I can't believe that you ---- ahhhhhhhh! Die you, you, you evil evil heretic!");
		e.other:SummonItem(9967); -- Karran's Head
		eq.attack(e.other:GetName());
	end
	item_lib.return_items(e.self, e.other, e.trade)
end
