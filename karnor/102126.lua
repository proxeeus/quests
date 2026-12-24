-- The Venril Sathir that the Spirit of Venril Sathir raises (ranger and druid epics). #Venril_Sathir (102112) is the normal one.
-- He leaves after 20 minutes, or up to a minute after a fight that is still going on by then.

function event_spawn(e)
	eq.set_timer("despawn", 20 * 60 * 1000);
end

function event_timer(e)
	if(e.timer == "despawn") then
		if(e.self:IsEngaged()) then
			eq.set_timer("despawn", 60 * 1000);
		else
			eq.stop_timer("despawn");
			eq.depop();
		end
	end
end
