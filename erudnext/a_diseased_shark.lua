-- Barnacle Breastplate Quest: she is pregnant, and her young come out when she dies (up to 8, from the wiki)

function event_death_complete(e)
	for i = 1, math.random(8) do
		eq.spawn2(24110, 0, 0, e.self:GetX() + math.random(-5, 5), e.self:GetY() + math.random(-5, 5), e.self:GetZ(), e.self:GetHeading()); -- a_young_shark
	end
end

-- END of FILE Zone:erudnext  ID:24120 -- a_diseased_shark
