function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Welcome to Melixis shop. Rrrr. Feel free to brrrowse through my wares. Melixis also find some [shiny tings] that she may trade you.");
	elseif(e.message:findi("dull ring")) then
		e.self:Say("For dat ting? You brrring Melixis some bracket mildew. Rarr.");
	elseif(e.message:findi("kinda shiny")) then
		e.self:Say("Hmm Hamed need faerix spores forrr potion. Rrrrr. You bring some to Melixis and she gives you the kinda shiny ring.");
	elseif(e.message:findi("really shiny")) then
		e.self:Say("You go find degenerated guk weed. Melixis gives you the really shiny ring.");
	elseif(e.message:findi("shiny")) then
		e.self:Say("In Melixis travels of the Odus, she find a [dull ring], a [kinda shiny ring] and a [really shiny ring]. Maybe you want to trade for those tings. Rrrr.");
	end
end

function event_trade(e)
	local item_lib = require("items");

	if(item_lib.check_turn_in(e.trade, {item1 = 14042})) then -- Guk Bracket Mildew
		e.self:Say("Many thanks.. rrrr.. here is dull ring.");
		e.other:SummonItem(13733); -- Copper Ring
		e.other:Ding();
		e.other:AddEXP(1000);
	elseif(item_lib.check_turn_in(e.trade, {item1 = 14043})) then -- Faerix Spores
		e.self:Say("Melixis thanks you, Hamed will be pleased. A kinda shiny ring is yours.");
		e.other:SummonItem(13731); -- Silver Ring
		e.other:Ding();
		e.other:AddEXP(1000);
	elseif(item_lib.check_turn_in(e.trade, {item1 = 14044})) then -- Degenerated Guk Weed
		e.self:Say("You done good job, furless one. Here is really shiny ring. Rarr..");
		e.other:SummonItem(13732); -- Gold Ring
		e.other:Ding();
		e.other:AddEXP(1000);
	end
	item_lib.return_items(e.self, e.other, e.trade)
end
