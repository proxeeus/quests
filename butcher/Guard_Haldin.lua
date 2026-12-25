function event_combat(e)
	if(e.joined) then
		e.self:Say("For the glory of Kaladim, have at thee!!");
	end
end

function event_death_complete(e)
	e.self:Say("My brothers of the Stormguard shall avenge me!!  Your days are numbered!");
end

function event_slay(e)
	e.self:Say("For the glory of Kaladim!! You are no more.");
end

function event_trade(e)
	local item_lib = require("items");
	if(item_lib.check_turn_in(e.trade, {item1 = 18905})) then -- Worn Rune
		e.self:Say("Eh, strapling? Ye got this from me ol' partner? Huh. Aye, I know what it means but ye're not hearin'. Here, take this. It was his but he's not needin' it now.");
		e.other:SummonItem(eq.ChooseRandom(5037, 5300)); -- Bronze Two Handed Battle Axe, Dwarven Axe
		e.other:Ding();
		e.other:AddEXP(30000);
	end
	item_lib.return_items(e.self, e.other, e.trade);
end
