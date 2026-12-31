-- Converted to .lua by Speedz
-- added saylink by robregen

function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Away from carver Cagrek you get!! Me's a busy troll. Must punish enmees of Grobb and feeds trolls a plenty. Trolls complain meats no good, complains dey want sum [special bread]. Dey says dey hears ogres have special meat which taste better den pris'ners of Grobb. Do you knows name of meat? What kinda [hehe meat] dat be? Tell me!!");
	elseif(e.message:findi("special bread")) then
		e.self:Say("It little known secret among trolls dat Cagrek know how to make tatsy bread from halfling. Dey say dere is plenty of dem out in the forest, ripe for the picking!! You bring carver Cagrek four of their tender little feet bones.");
	elseif(e.message:findi("hehe meat")) then
		e.self:Say("HEHE meat!! What dat stand for? Mes need some of dis HEHE meat!! Gos and get me some. Cagrek not just want some. Cagrek want more dan twenny!! Cagrek want three HEHE meat and mes want HEHE recipe. You get and me makes " .. e.other:GetName() .. " honeraree carver. Me gives you Grobb Cleaver. It cuts skins like dey butter!!");
	elseif(e.message:findi("fungus dung pie")) then -- Help Hergor Get Fatter
		e.self:Say("Oh nos!!! Him wants anudder wum?!! Me just makes wum fer him!! You gos ta swamp and gets me sume spore mushrooms. Be carefuls, dey easy ta bash, but sumtimes yous bash dem too gud and dey fall apparts. Gets me four and me can make pie.");
	elseif(e.message:findi("oven mittens")) then
		e.self:Say("Oven Mittens?!! Whut you need for? You no cook!! If you be tinkin you a cook me will gives you Oven Mittens, but first you brings me tree, not Wun or Too, but Tree Froglok Meats and also gives me Ten gold. You do dis den you get Grobb Oven Mittens.");
	end
end

function event_trade(e)
	local item_lib = require("items");
	if (item_lib.check_turn_in(e.trade, {item1 = 16183, item2 = 16183, item3 = 16183, item4 = 16183})) then
		e.self:Say("Whut tooks you so long!! Ah, dis please Cagrek as I can grind dese up to make special bread. Me get on that right away. Here is you reward, now out of Cagrek's way.");
		e.other:SummonItem(28243);
		e.other:Ding();
		e.other:Faction(376,15,0);
	elseif (item_lib.check_turn_in(e.trade, {item1 = 13368, item2 = 13368, item3 = 13368, item4 = 18940})) then
		e.self:Say("Finally!! What takes yous so long? Now carver Cagrek try and makes meat and feeds to trolls. Yous getting to be deputy carver. Mes give you Grobb cleaver!! Make strong and smarts on you it will. Just like carver Cagrek.");
		e.other:SummonItem(5413);
		e.other:Ding();
		e.other:Faction(235,10,0); -- Da Bashers
		e.other:Faction(222,-10,0); -- Broken Skull Clan
		e.other:AddEXP(1000);
		e.other:GiveCash(0,0,0,3);
	elseif (item_lib.check_turn_in(e.trade, {item1 = 12191, item2 = 12191, item3 = 12191, item4 = 12191})) then -- Spore Mushroom
		e.self:Say("Gud werk!! Me already, err, founds, dung part of meal. Here we go. One Fungus Dung Pie!! Enjoys.");
		e.other:SummonItem(12210); -- Fungus Dung Pie
		e.other:Ding();
		e.other:Faction(235,10,0); -- Da Bashers
		e.other:Faction(222,-10,0); -- Broken Skull Clan
		e.other:AddEXP(100);
		e.other:GiveCash(0,0,5,0);
	elseif (item_lib.check_turn_in(e.trade, {item1 = 13409, item2 = 13409, item3 = 13409, gold = 10})) then -- Froglok Meat
		e.self:Say("Bouts time you gets everting!! Here is you Grobb Oven Mittens. Dey good to keep you from hot stuff.");
		e.other:SummonItem(12211); -- Grobb Oven Mittens
		e.other:Ding();
		e.other:Faction(235,10,0); -- Da Bashers
		e.other:Faction(222,-10,0); -- Broken Skull Clan
		e.other:AddEXP(100);
	end
	item_lib.return_items(e.self, e.other, e.trade)
end
