-- Urako's Big Mistake: The Captain
function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Yes?");
	elseif(e.message:findi("back to the closet")) then
		e.self:Emote("lets out a long sigh.");
		e.self:Say("If I must...but only if I can take a bit of my former life with me inside the closet. Since my boat is broken, bring me a Ship in a Bottle and I will accept my fate.");
	end
end

function event_trade(e)
	local item_lib = require("items");
	local done = item_lib.check_turn_in(e.trade, {item1 = 12218}); -- Ship in a Bottle
	if(done) then
		e.self:Say("At least I can dream I'm on this ship out on the wide open sea...Thanks friend. You know what would make being in that closet easier? Having my friend The Minstrel playing music. I heard Basher Avisk trying to hum a tune that I know The Minstrel plays a lot. Maybe he knows where to find The Minstrel. Hmm...I doubt he'll know what a minstrel is...better ask him about the [tune] he's always humming.");
		e.other:SummonItem(12215); -- The Captain
	end
	item_lib.return_items(e.self, e.other, e.trade);
	if(done) then
		eq.depop();
	end
end
