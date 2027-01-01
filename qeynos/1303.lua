-- a_young_lion, the final test of the Steel Warriors. Grahan Rothkar spawns it and calls it off after ten minutes.
function event_signal(e)
	if(e.signal == 1) then
		eq.depop();
	end
end
