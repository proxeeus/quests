function event_spawn(e)
	e.self:Shout("What a lovely diseased filled place! Tra la la.");
	eq.set_timer("shout",600000);
end

function event_timer(e)
	if(e.timer == "shout") then
		e.self:Shout("What a lovely diseased filled place! Tra la la.");
	end
end

function event_combat(e)
	if(e.joined == true) then
		e.self:Say("Tra la la.  In the name of the Dark Reflection, you will die now.");
	end
end

function event_death_complete(e)
	e.self:Say("Tra la . . . Oh . . . Rats . . .");
end

function event_slay(e)
	e.self:Say("Ha haa!  Told you!");
end
