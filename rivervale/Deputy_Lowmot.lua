function event_say(e)
	if(e.message:findi("nice hat")) then
		e.self:Say(string.format("Thank you, It is worn with pride and is the symbol of the Rivervale Militia."));
	end
end

function event_trade(e)
local item_lib = require("items");

	if(item_lib.check_turn_in(e.trade, {item1 = 13959})) then
		e.self:Say("Oh good! Hey. You are not Jillin..  Helping out Blinza huh? She is quite a woman.. Yes indeed. Quite a woman..  ah.. Oh sorry. Here you go. Thanks again. Mayor Gubbin will be pleased.");
		e.other:GiveCash(7,0,0,0);
		e.other:Faction(355,4,0); -- Storm Reapers
		e.other:Faction(286,4,0); -- Mayor Gubbin
		e.other:Faction(292,4,0); -- Merchants of Rivervale
		e.other:Faction(324,-4,0); -- Unkempt Druids
		e.other:AddEXP(1000); 
	else
		item_lib.return_items(e.self, e.other, e.trade);
	end
end

function event_combat(e)
	if(e.joined) then
		e.self:Say(string.format("Time to die %s.", e.other:GetCleanName()));
	end
end

function event_death_complete(e)
	e.self:Say("My comrades will avenge my death.");
end

--END of FILE Zone:rivervale  ID:19110 -- Deputy_Lowmot
