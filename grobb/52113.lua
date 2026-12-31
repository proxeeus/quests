-- Urako's Big Mistake: The Minstrel
function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Emote("stops playing a lively tune.");
		e.self:Say("Come to enjoy my music?");
	elseif(e.message:findi("back to the closet")) then
		e.self:Say("No!! I'm getting so good!! Even these trolls appreciate my music! <sigh>...fine I'll go. But before I do, can you do me a favor first? I'd like to study a new instrument. I hear that some lizardmen near the ogre city make an interesting instrument called a fife. If you can get me a few samples, say four, just to make sure I get a good quality one, I'll gladly go back in the closet.");
	end
end

function event_trade(e)
	local item_lib = require("items");
	local done = item_lib.check_turn_in(e.trade, {item1 = 12198, item2 = 12198, item3 = 12198, item4 = 12198}); -- Lizardman Scout Fife
	if(done) then
		e.self:Say("Oh good, you got four!! I hope at least one of them is of decent quality. Well, guess I should keep up my end of the bargain. Let's go.");
		e.other:SummonItem(12216); -- The Minstrel
	end
	item_lib.return_items(e.self, e.other, e.trade);
	if(done) then
		eq.depop();
	end
end
