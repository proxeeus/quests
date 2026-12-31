-- Tunic of Ridossan Quest (Paineel): the kobold water supply takes the Harbinger of Bertoxxulous.
function event_trade(e)
	local item_lib = require("items");

	if(item_lib.check_turn_in(e.trade, {item1 = 1799})) then -- Harbinger of Bertoxxulous
		e.other:SummonItem(1892); -- Empty Jar
		e.other:Ding();
		e.other:AddEXP(1000);
	end
	item_lib.return_items(e.self, e.other, e.trade)
end
