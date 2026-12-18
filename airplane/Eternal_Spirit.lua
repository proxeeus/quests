-- Converted to .lua using MATLAB converter written by Stryd
-- Find/replace data for .pl --> .lua conversions provided by Speedz, Stryd and Sorvani
---------------------------------------------------------------------------------------
-- on death of Eternal Spirit, two a soul harvester spawn
--
-- The Shaman Epic 1.5 talisman hand-in (57081 -> 57083) was removed: it is later-era
-- content, and neither this NPC nor the giver of 57081 (8115, freportn) ever spawns.
--

function event_death_complete(e)
	eq.spawn2(71106,0,0,e.self:GetX()+10,e.self:GetY(),e.self:GetZ(),e.self:GetHeading()):AddToHateList(e.other,1);
	eq.spawn2(71106,0,0,e.self:GetX()-10,e.self:GetY(),e.self:GetZ(),e.self:GetHeading()):AddToHateList(e.other,1);
end
