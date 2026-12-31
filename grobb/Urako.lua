-- Converted to .lua by Speedz
-- added saylink by robregen

function event_say(e)
	if(e.message:findi("Hail")) then
		e.self:Say("Me says hi to you.  What you want from me?  Oh!!  Me shaman trainer.  You must be shaman.  Are you [shaman Darkone]?");
	elseif(e.message:findi("shaman darkone")) then
		e.self:Say("You choose rite if you bes a shaman.  Wes da best.  You remember ta not get in Kaglari way.  He get mad berry easy.  He gets berry mad at Urako if he finds out me make [big mistake].");
	elseif(e.message:findi("big mistake")) then
		e.self:Say("Kaglari makes Urako cleans his kwarters.  He says nots to open closet.  Me make mistake and opens his closet and out comes da skeletons.  Dey runs out into Grobb.  Me needs ta gets dem back before Kaglari finds out.  Me needs sumwun to [collect Kaglari skeletons].");
	elseif(e.message:findi("collect kaglari skeletons")) then
		e.self:Say("Tank you!!  Dere is fours of dem.  You can finds dem here in Grobb.  I no tink dey will want to come homes to Kaglari's closet.  You ask dem to [come back to the closet] and see whut dey say.  If you gets dem back me promise to gives you a [Kaglari mana doll].");
		eq.unique_spawn(52111,0,0,-265,156,7,304); -- The Baker, behind the bar of Gunthak's Belch
	elseif(e.message:findi("kaglari mana doll")) then
		e.self:Say("Kaglari catch many humans.  He pull spirit from dem and force into dolls.  Now deir spirit give shaman extra mana.  Dey good power source.  Now humans good for someting.  Da mana dolls only for shaman power.");
	end
end

function event_trade(e)
	local item_lib = require("items");
	if(item_lib.check_turn_in(e.trade, {item1 = 12213, item2 = 12214, item3 = 12215, item4 = 12216})) then -- The Baker, The Butcher, The Captain, The Minstrel
		e.self:Say("Ohh, tank you!! Kaglari not hafta do bad tings to Urako!! Me berry berry happy!! Oh, here is da doll, me tanks you a lot!!");
		e.other:SummonItem(12212); -- Kaglari Mana Doll
		e.other:Ding();
		e.other:Faction(237,10,0); -- Dark Ones
		e.other:Faction(308,10,0); -- Shadowknights of Night Keep
		e.other:AddEXP(1000);
		e.other:GiveCash(0,0,0,5);
	end
	item_lib.return_items(e.self, e.other, e.trade)
end
