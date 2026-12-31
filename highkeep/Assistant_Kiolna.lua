function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Hello! I am Jaylin's new assistant, Kiolna. If you wish to hand in your keys, please give them to me and I will be happy to assist you! It is a pleasure doing business with you.");
	end
end

function event_trade(e)
	local item_lib = require("items");

	if(item_lib.check_turn_in(e.trade, {item1 = 12143})) then
		e.self:Say("I am sorry to see you check out. Here is all you had in your box. We hope to serve you again. Have a nice day!! Next!");
		e.other:SummonItem(18936);
	elseif(item_lib.check_turn_in(e.trade, {item1 = 12193})) then
		e.self:Say("I am sorry to see you check out. Here is all you had in your box. We hope to serve you again. Have a nice day!! Next!");
		e.other:SummonItem(13323);
		e.other:Ding();
		e.other:AddEXP(500);
		e.other:GiveCash(0,4,5,1);
	elseif(item_lib.check_turn_in(e.trade, {item1 = 13823})) then -- H.K. 401, High Guard Battlestaff
		e.self:Say("I am sorry to see you check out. Here is all you had in your box. We hope to serve you again. Have a nice day!! Next!");
		e.other:SummonItem(13828); -- Staff Segment B
		e.other:Ding();
		e.other:AddEXP(500);
		e.other:GiveCash(0,0,7,0); -- 7 gold, from the wiki
	end
	item_lib.return_items(e.self, e.other, e.trade)
end

function event_combat(e)
	if(e.joined) then
		e.self:Say("Guards!!  Guards!!");
	end
end

function event_death_complete(e)
	e.self:Say("My comrades will avenge my death.");
end
