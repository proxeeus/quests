-- Spawned by the death of a soul carrier (a_soul_carrier.lua). The only trigger of the Keeper of Souls:
-- one Keeper after 60-100 minutes. Nottap stays 2.5 hours, and no new Keeper can be started until he is gone.
function event_spawn(e)
	eq.set_timer("keeper",math.random(3600000,6000000));
	eq.set_timer("leave",9000000);
end

function event_timer(e)
	if(e.timer == "keeper") then
		eq.stop_timer("keeper"); -- quest timers repeat
		eq.spawn2(71075,0,0,-672,441,152,390);
	elseif(e.timer == "leave") then
		eq.stop_timer("leave");
		eq.depop();
	end
end
