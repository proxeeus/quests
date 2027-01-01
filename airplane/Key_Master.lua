local counter;

function event_spawn(e)
	counter = 0;
end

function event_signal(e)
	if(e.signal == 1) then -- azarack
		counter = counter + 1;
		if(counter == 9) then
			eq.spawn2(71059,0,0,-602.2,-254.4,-333.5,403);
			counter = 0;
		end
	end
end

function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Hello there, brave traveller. I sell keys that take you to other islands in this here Plane of Sky. My prices are the best around. Heh, heh.");
	end
end

function event_cast_begin(e)
	if(e.spell:ID() == 982) then
		e.self:Shout(e.self:GetTarget():GetName() .. "!");
	end
end

-- END of FILE Zone:airplane  ID:2977 -- Key_Master
