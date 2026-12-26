function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Make it a habit of walking into peoples rooms now do ya? Well seeing as I'm here on business I may have a [proposition] for you.");
	elseif(e.message:findi("proposition")) then
		if(e.other:GetFaction(e.self) > 5) then -- needs indifferent or better
			e.self:Say("You need to prove your dedication to our cause before I can discuss such matters with you.");
		else
			e.self:Say("I'm in the employment of an alchemist that desires some rare venom from this region of Norrath. I will reward you with a special weapon treatment if you can return to me with a venomous spikefish poison sac, an ancient poison sac, an ancient snake fang, and the blood of a necromancer.");
		end
	elseif(e.message:findi("special weapon treatment")) then
		e.self:Say("My employer has uncovered the secrets of the Bloodclaw and can reproduce the weapon treatment used in the forging of the legendary Stiletto of the Bloodclaw.");
	end
end

function event_trade(e)
	local item_lib = require("items");

	if(item_lib.check_turn_in(e.trade, {item1 = 31828,item2 = 22570, item3 = 6949,item4 = 6950})) then
		e.self:Say("Here is the weapon treatment that I have promised you. Use it with any standard forged weapon. Choose your preferred weapon carefully as there is only enough of the substance for a single treatment.");
		e.other:Faction(223,2,0); -- Circle of Unseen Hands
		e.other:Faction(291,-1,0); -- Merchants of Qeynos
		e.other:Faction(230,1,0); -- Corrupt Qeynos Guards
		e.other:Faction(262,-1,0); -- Guards of Qeynos
		e.other:Faction(273,1,0); -- Kane Bayle
		e.other:SummonItem(22571);
		e.other:Ding();
		e.other:AddEXP(500);
		eq.depop_with_timer(); -- he leaves, and is back after his respawn time
	end
	item_lib.return_items(e.self, e.other, e.trade);
end
