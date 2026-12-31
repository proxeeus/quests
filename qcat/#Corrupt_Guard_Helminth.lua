---- Quest: Qeynos Badge of Honor (Badge #4)
-- A rotting sentry comes from behind a few seconds later. Azibelle Spavin appears when he dies.

function event_spawn(e)
	eq.set_timer("sentry",5000);
	eq.set_timer("depop",20 * 60 * 1000);
end

function event_timer(e)
	if(e.timer == "sentry") then
		eq.stop_timer("sentry");
		eq.unique_spawn(45208,0,0,-50,328,-38,0); -- #a_rotting_sentry
	elseif(e.timer == "depop") then
		eq.depop();
	end
end

function event_death_complete(e)
	eq.unique_spawn(45210,0,0,-266,441,-37,128); -- #Azibelle_Spavin
end
