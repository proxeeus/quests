function event_say(e)
	if(e.message:findi("reanimation")) then
		-- the wiki's line, with the lightstone he takes here in place of the Fire Beetle Eye
		e.self:Say("So you want the powder of reanimation, eh? Well, you can have it if you can get it from that terrible abomination I have created! Perhaps you have a greater lightstone for me so that I may see my way out of here!");
	else
		e.self:Say('Close the door and be gone fool! You are going to give away my hiding spot!');
	end
end

function event_trade(e)
	local item_lib = require("items");
	
	if(item_lib.check_turn_in(e.trade, {item1 = 10400})) then
		e.self:Say('At last I may leave this place!! Good luck destroying my abomination, you will surely need it against my most powerful yet uncontrolable creation!');
		e.other:Ding();
		e.other:Faction(238,1);
		e.other:Faction(245,-1);
		e.other:Faction(255,-1);
		e.other:Faction(240,-1);
		eq.unique_spawn(63111,0,0,60,622,20,0); -- spawns Khrixs Abomination
		e.other:AddEXP(1000);
	end
	item_lib.return_items(e.self, e.other, e.trade)
end

function event_combat(e)
	if(e.joined) then
		e.self:Say("How dare you attack me, the mighty Khrix!! You shall die for your insolence!!");
	end
end

function event_slay(e)
	e.self:Say("Hahaha, that will teach you to mess with the likes of me!");
end

-- Khrix_Fritchoff  zone - unrest.
