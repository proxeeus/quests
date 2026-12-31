-- The Orc Impaler: Morin Shadowbane (kithicor) sends the player here. Exp amounts are from P2002.
function event_say(e)
	if e.message:findi("morin sent me") then
		e.self:Say("Morin Shadowbane, the great ranger, sent you to assist us? A strong ranger you must be if he has sent you personally. There is a great evil shaking the land, and it has spread its tendrils into Kithicor Forest. We believe the [shadowed men] are involved with this, somehow.");
	elseif e.message:findi("shadowed men") then
		e.self:Say("The shadowed men have recently begun to appear with vile purposes unknown to us. Their leader wanders these woods with a contingent of guards. Bring us his code book, and we may learn more of their plans.");
	end
end

function event_trade(e)
	local item_lib = require("items");

	if item_lib.check_turn_in(e.trade, {item1 = 20636}) then -- Shadowed Code Book
		e.self:Say("Excellent work, " .. e.other:GetCleanName() .. "! According to these codes, it seems the Ghoul Boss has been alerted to our probes now that his messenger is missing. We have a scout, Glidara Myllar, that may be in danger. Give her this note as soon as you can, she is in grave danger!");
		e.other:SummonItem(20635); -- Warning to Glidara
		e.other:Ding();
		e.other:AddEXP(1500);
	elseif item_lib.check_turn_in(e.trade, {item1 = 20639}) then -- Orders for Bryn
		e.self:Say("The vile Ghoul Boss has been defeated! My new orders state to arm you with our finest weaponry. Take this, the mighty Orc Impaler. Safe journeys, brave adventurer.");
		e.other:SummonItem(7330); -- Orc Impaler
		e.other:Ding();
		e.other:AddEXP(15000);
	end
	item_lib.return_items(e.self, e.other, e.trade);
end

function event_combat(e)
	if e.joined then
		e.self:Say("How dare you!");
	end
end

function event_death_complete(e)
	e.self:Say("My comrades will avenge my death.");
end
