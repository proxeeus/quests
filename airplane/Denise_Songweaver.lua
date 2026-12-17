function event_spawn(e)
	eq.set_timer("depop",300000);
	e.self:Say("Rejoice and sing my friend.");
end

function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Hi there " .. e.other:GetName() .. "! I give three sections of the test of songs, Clarisa does the rest. Do you wish to take the test of pitch, voice, tone or have you come for trade?");
	elseif(e.message:findi("pitch")) then 	--Bard test of pitch
		e.self:Say("The pitch that we sing and play has a great affect on those that listen.  Keep this in mind, " .. e.other:GetName() .. ", and you shall always be welcome in taverns and inns.  Now if you return to me Phosphoric Globe, a Shimmering Diamond, and crude wooden flute I will give to you Ervaj's Flute of Flight.");
	elseif(e.message:findi("voice")) then 	--bard test of voice
		e.self:Say("The sweet sound rising forth from our throats are what makes us truly great.  Go forth and give voice to your songs, and return to me a platinum disc, a music box, and a light woolen mantle. If you do this I shall give you the Songweaver's Mantle. Good luck!");
	elseif(e.message:findi("tone")) then 	--bard test of tone
		e.self:Say("Tone is important to all singers. Prove to me that you can keep your tone even and pure by bringing me an Ochre Tessera, a songbird statuette, and a light woolen mask. If you do this I will give you the Mask of the Songbird.");
	elseif(e.message:findi("trade")) then
		e.self:Say("I am looking to trade back for the Mask of the Songbird, Songweaver's Mantle or Agilmente's Flute of Flight that I gave out long ago. I have a few things that will be of more use to someone than those inferior quality items.");
	end
end

function event_trade(e)
	local item_lib = require("items");
	if(item_lib.check_turn_in(e.trade, {item1 = 20947, item2 = 20824, item3 = 20825})) then 	--bard test of pitch using crude wooden flute, phosphoric globe, and shimmering diamond
		e.other:SummonItem(27722); --Ervaj's flute of flight
		e.other:AddEXP(100000);
		e.self:Say("Excellent! Take this as your reward.");
		e.other:Ding();
		eq.depop();
	elseif(item_lib.check_turn_in(e.trade, {item1 = 20940, item2 = 20822, item3 = 20823})) then --bard test of voice using light woolen mantle, music box, platinum disc
		e.other:SummonItem(27721); --mantle of the songweaver
		e.other:AddEXP(100000);
		e.self:Say("Excellent! Take this as your reward.");
		e.other:Ding();
		eq.depop();
	elseif(item_lib.check_turn_in(e.trade, {item1 = 20933, item2 = 20821, item3 = 20820})) then --bard test of tone using ochre tessera, light woolen mask, songbird statuette
		e.other:SummonItem(27720); --mask of song
		e.other:AddEXP(100000);
		e.self:Say("Excellent! Take this as your reward.");
		e.other:Ding();
		eq.depop();
	elseif(item_lib.check_turn_in(e.trade, {item1 = 2711})) then --trade: mask of the songbird
		e.other:SummonItem(27720); --mask of song
		e.self:Say("Thank you for bringing me back the Mask of the Songbird. Here's something much better.");
		e.other:Ding();
	elseif(item_lib.check_turn_in(e.trade, {item1 = 2710})) then --trade: songweaver's mantle
		e.other:SummonItem(27721); --mantle of the songweaver
		e.self:Say("Thank you for bringing me back the Songweaver's Mantle. Here's something much better.");
		e.other:Ding();
	elseif(item_lib.check_turn_in(e.trade, {item1 = 14564})) then --trade: agilmente's flute of flight
		e.other:SummonItem(27722); --ervaj's flute of flight
		e.self:Say("Thank you for bringing me back Agilmente's Flute of Flight. Here's something much better.");
		e.other:Ding();
	end
	item_lib.return_items(e.self, e.other, e.trade)
end

function event_timer(e)
	eq.stop_timer("depop");
	eq.depop();
end

-------------------------------------------------------------------------------------------------
-- Converted to .lua using MATLAB converter written by Stryd
-- Find/replace data for .pl --> .lua conversions provided by Speedz, Stryd, Sorvani and Robregen
-------------------------------------------------------------------------------------------------
