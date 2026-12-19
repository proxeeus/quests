-- Commander Streaven (firiona, npc 84412): Trooper Scale Breastplate step. Vekis calls him to the bridge.
-- He leaves after 30 minutes if nobody kills him, so implants don't pile up Streavens.

function event_spawn(e)
	eq.set_timer("leave", 1800000);
end

function event_timer(e)
	if e.timer == "leave" then
		eq.stop_timer("leave");
		if not e.self:IsEngaged() then
			eq.depop();
		else
			eq.set_timer("leave", 60000);
		end
	end
end
