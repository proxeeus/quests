function event_spawn(e)
	eq.set_timer("depop",300000);
	e.self:Say("I am here to do your bidding, Enchanter Spirit!");
end

function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Welcome. I am Enchantress Enderbite. Do you wish to test your powers? Or have you come to trade back an old item?");
	elseif(e.message:findi("disillusion")) then  	--enchanter test of disillusion
		e.self:Say("Disillusion it is. Proceed upward through the sky and return to me a Harpy Statuette, a Black Nebulous Sapphire, and an Adamintium Earring. This will prove your abilities to me and I will reward you with an Earring of Displacement.");
	elseif(e.message:findi("memorization")) then 	--enchanter test of memorization
		e.self:Say("Memorization it is. Proceed upward through the sky and return to me a Carmine Spiroc Feather, a Ganoric Poison, and a Glowing Necklace. This will prove your abilities to me and I will reward you with a Necklace of Whispering Winds.");
	elseif(e.message:findi("incapacitation")) then 	--enchanter test of incapacitation
		e.self:Say("Incapacitation it is. Proceed upward through the sky and return to me an Efreeti Wind Staff, some Sweet Nectar, a Black Sky Diamond, and a Large Sky Sapphire. This will prove your abilities to me and I will reward you with the Staff of Warding Winds.");
	elseif(e.message:findi("trade")) then
		e.self:Say("I have decided that the Rod of Warding Winds is not fitting for a person of your significance. Bring me one of these rods and I will replace it with something that will suit you a tad more.");
	elseif(e.message:findi("test")) then 
		e.self:Say("Great, let us waste no more time! I have three tests from which you may choose. They are disillusion, memorization, and incapacitation.");
	end
end

function event_trade(e)
	local item_lib = require("items");
	if(item_lib.check_turn_in(e.trade, {item1 = 20774, item2 = 20952, item3 = 20773})) then 					--enchanter test of disillusion using adamantium earring, harpy statuette, black nebulous sapphire
		e.other:SummonItem(14559);  --earring of displacement
		e.other:AddEXP(100000);
		e.self:Say("Good. Take this as your reward.");
		e.other:Ding();
		eq.depop();
	elseif(item_lib.check_turn_in(e.trade, {item1 = 20959, item2 = 20775, item3 = 20776})) then 				--enchanter test of memorization using carmine spiroc feather, ganoric poison, glowing necklace
		e.other:SummonItem(14558);  --necklace of whispering winds
		e.other:AddEXP(100000);
		e.self:Say("Good. Take this as your reward.");
		e.other:Ding();
		eq.depop();
	elseif(item_lib.check_turn_in(e.trade, {item1 = 20777, item2 = 20779, item3 = 20778, item4 = 20966})) then 	--enchanter test of incapacitation using black sky diamond, efreeti wind staff, large sky sapphire, sweet nectar
		e.other:SummonItem(27711); 	--rod of protecting winds
		e.other:AddEXP(100000);
		e.self:Say("Good. Take this as your reward.");
		e.other:Ding();
		eq.depop();
	elseif(item_lib.check_turn_in(e.trade, {item1 = 11688})) then --trade: rod of warding winds
		e.other:SummonItem(27711); 	--rod of the protecting winds
		e.self:Say("Good. Take this in its place.");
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
