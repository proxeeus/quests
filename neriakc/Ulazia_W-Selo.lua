-- Ulazia_W`Selo (42080), Divine Duty: healing and cures for a donation. Text and prices are from the wiki.
-- The wiki doesn't name the heal or the faction it takes: Healing (12) and indifferent or better are choices.

function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Welcome to the Spires of Innoruuk. May your destiny be paved with the Words of Innoruuk. What is it you seek? [Healing]? [Curing of disease]? [Curing of poison]? That is my divine duty. So commands Master Zexus.");
	elseif(e.message:findi("heretics")) then
		e.self:Say("Speak not of Teir'Dal Heretics. Those Teir'Dal who do not follow Innoruuk shall be cut down! Master Kerton R`dev of the Spires of Innoruuk is seeing to that.");
	elseif(e.message:findi("who is innoruuk")) then
		e.self:Say("You speak the name of the Prince of Hate. He is the higher power who set the Teir'Dal upon this land. All Teir'Dal pay homage to him. If they do not, they are surely [heretics]. And, if they are heretics, they surely must die!");
	elseif(e.message:findi("who are the teir'dal")) then
		e.self:Say("I see the ancient language of the elf kind has been neglected. We dark elves are the Teir'Dal, superior to all elves. The high elves are known as the Koada'Dal and the wood elves are the Feir'Dal. There was once another, but that race is now extinct.");
	elseif(e.other:GetFaction(e.self) < 6) then
		if(e.message:findi("healing")) then
			e.self:Say("So, it is the binding of wounds you desire. I could hardly tell with the smell of sacrifice drifting through the corridors of the Spires of Innoruuk. To be healed, I require a donation of 10 gold coins.");
		elseif(e.message:findi("disease")) then
			e.self:Say("Whatever the malady, I can surely rid you of it. First, you must donate 6 gold coins. The power of life is not easily acquired when you follow the unholy might of Innoruuk.");
		elseif(e.message:findi("poison")) then
			e.self:Say("So, a toxic substance races to your heart? It is best we stop that at once! Ah... But, before I go on, you must pay the required donation of 8 gold coins.");
		end
	end
end

function event_trade(e)
	local item_lib = require("items");
	local spell = 0;

	-- check_turn_in takes any sum that is large enough, so the highest price comes first. return_items gives the change back.
	if(e.other:GetFaction(e.self) < 6) then
		if(item_lib.check_turn_in(e.trade, {gold = 10})) then
			spell = 12; -- Healing
		elseif(item_lib.check_turn_in(e.trade, {gold = 8})) then
			spell = 203; -- Cure Poison
		elseif(item_lib.check_turn_in(e.trade, {gold = 6})) then
			spell = 213; -- Cure Disease
		end
	end

	if(spell > 0) then
		e.self:Say("May the breath of life pass through your failing body and cast its foes from you. Unnngh... Praise Innoruuk!");
		e.self:CastSpell(spell, e.other:GetID());
	end
	item_lib.return_items(e.self, e.other, e.trade)
end
