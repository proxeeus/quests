---- Quest: Qeynos Badge of Honor (Badge #4)

function event_spawn(e)
	eq.set_timer("depop",20 * 60 * 1000);
end

function event_timer(e)
	if(e.timer == "depop") then
		eq.depop();
	end
end
