-- Urako's Big Mistake: The Baker
function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Sorry. Nothing to sell at this time. Maybe later. Good day.");
	elseif(e.message:findi("back to the closet")) then
		e.self:Say("Back to the closet?!! I just got out. I would go back if I had a pair of [Oven Mittens].");
	end
end

function event_trade(e)
	local item_lib = require("items");
	local done = item_lib.check_turn_in(e.trade, {item1 = 12211}); -- Grobb Oven Mittens
	if(done) then
		e.self:Say("Ahh!! Oven Mittens!! Kinda' large, don't you think?!! Oh well, now I can bake all I want without burning my hands. OK!! Let's go. I overheard some Basher named Nanrum saying he spotted my friend, The Butcher. You should ask him [wheres the skeleton].");
		e.other:SummonItem(12213); -- The Baker
	end
	item_lib.return_items(e.self, e.other, e.trade);
	if(done) then
		eq.depop();
	end
end
