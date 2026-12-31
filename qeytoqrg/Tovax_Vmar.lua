function event_say(e)
	e.self:Say("Is that your BREATH..or did something die in here..now go away!");
end

-- The second stop at the tree on his nightly round (grid 26, number 59). The wiki says that he drops the letter there "randomly or rarely".
function event_waypoint_arrive(e)
	if(e.wp == 58 and math.random(100) <= 50) then
		eq.create_ground_object(18802, e.self:GetX(), e.self:GetY(), e.self:GetZ(), 0, 300000); -- A Letter To Opal, for 5 minutes
	end
end

function event_trade(e)
	local item_lib = require("items");

	if(item_lib.check_turn_in(e.trade, {item1 = 18802})) then -- A Letter To Opal
		e.self:Say("Oh yeah that's mine. Thanks chump... I mean chum. Here's a little something for you.");
		e.other:Ding();
		e.other:Faction(221,50,0); -- Bloodsabers
		e.other:Faction(262,-10,0); -- Guards of Qeynos
		e.other:Faction(296,10,0); -- Opal Dark Briar
		e.other:Faction(341,-10,0); -- Priests of Life
		e.other:Faction(230,10,0); -- Corrupt Qeynos Guards
		e.other:AddEXP(8000);
	end
	item_lib.return_items(e.self, e.other, e.trade);
end

function event_combat(e)
	e.self:Say("Ooh... Aaah! No! Please! Ouch...Aarghhhhh!");
end

function event_death_complete(e)
	e.self:Say("My comrades will avenge my death.");
end
