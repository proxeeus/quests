-- Urako's Big Mistake: The Butcher
function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Hello there!");
	elseif(e.message:findi("back to the closet")) then
		e.self:Say("Darn!! I was just starting to have fun. Tell you what. You find me a nice Ogre Butcher Apron and I will gladly go back to my cramped quarters.");
	end
end

function event_trade(e)
	local item_lib = require("items");
	local done = item_lib.check_turn_in(e.trade, {item1 = 12217}); -- Ogre Butcher Apron
	if(done) then
		e.self:Say("Thanks!! Now I'm a real butcher just like Carver Cagrek!! Ok, before you take me back, we need to find my friend The Captain. Last I heard, he was boating around the swamp. Ask the guards outside if they have [seen the captain].");
		e.other:SummonItem(12214); -- The Butcher
	end
	item_lib.return_items(e.self, e.other, e.trade);
	if(done) then
		eq.depop();
	end
end
