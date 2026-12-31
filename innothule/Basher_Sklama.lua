function event_combat(e)
	if (e.joined) then
		e.self:Say("I shall pluck you limb from limb!!");
	end
end

function event_death_complete(e)
	e.self:Say("Curse you!! Da bashers will have yer head.");
end

function event_slay(e)
	e.self:Say("Those who play with da Basher always gets bashed good!!");
end

function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Me hear dat dere are humans, elves and other weaklings hunting in da swamp.");
	elseif(e.message:findi("seen the captain")) then -- Urako's Big Mistake
		e.self:Say("The bone captain? Him funny ting. Him ask me where ta find a boat. Me says me seen wun up north, but it not so gud boat. Lotsa holes. He go anyway. Mebbe him sink, mebbe not.");
		eq.unique_spawn(46105,0,0,800,-1640,-23,0); -- The Captain
	end
end

-- END of FILE Zone:innothule  ID:228 -- Basher_Sklama

