---- Quest: Researcher's Badge (Badge #3), an empty tile of the rat test
-- Takes a Live Enchanted Rat. The jars have to be used in the order 1, 2, 3: one out of order ends the test, and the jar is lost.

local SPAWNER = 2178;
local ENCHANTED = 2181;
local JARS = {
	{live = 2584, empty = 2587},
	{live = 2585, empty = 2588},
	{live = 2586, empty = 2589}
};

function event_trade(e)
	local item_lib = require("items");
	local spawner = eq.get_entity_list():GetMobByNpcTypeID(SPAWNER);

	if(spawner.valid) then
		local used = tonumber(spawner:GetEntityVariable("jars")) or 0;
		for number, jar in ipairs(JARS) do
			if(item_lib.check_turn_in(e.trade, {item1 = jar.live})) then
				if(number == used + 1) then
					spawner:SetEntityVariable("jars",tostring(number));
					e.other:SummonItem(jar.empty); -- Empty Enchanted Jar
					eq.spawn2(ENCHANTED,0,0,e.self:GetX(),e.self:GetY(),1,0);
					eq.depop();
				else
					eq.signal(SPAWNER,2);
				end
				break;
			end
		end
	end
	item_lib.return_items(e.self, e.other, e.trade)
end
