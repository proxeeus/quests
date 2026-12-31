function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Grrrrrr!!"); 
	elseif(e.message:findi("megan")) then
		if(e.other:GetFaction(e.self) < 6) then
			if(e.self:GetX() == -1161 and e.self:GetY() == 2022) then	-- only from his own spot, not on the way
				e.self:Say("Ruff... ruff... woof!");
				eq.start(276);
			end
		else
			e.self:Emote("growls at you. It can sense you are an enemy of the Wolves of the North.");
		end
	end
end