-- Converted to .lua by Speedz

function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Greetings, young one. I am Manik Compolten, High Watchman. Are you a [new warrior] or an [experienced fighter]?");
	elseif(e.message:findi("new warrior") or e.message:findi("keycard")) then
		local fac = e.other:GetFaction(e.self);
		if(fac <= 4) then -- amiable or better (wiki: Series_C_Black_Boxes)
			if(e.message:findi("keycard")) then
				e.self:Say("Here. Remember, I will give you only one keycard at a time. These keycards only work for the C series clockworks."); -- EverQuest.chm, Series_C_Black_Boxes.htm
			else
				e.self:Say("It is always good to see new blood amongst the Gemchoppers. I have a small task for you. Take this keycard. I will give you only one at a time. Use each to obtain blackboxes for the C series clockworks. I am sure you are familiar with the clockworks. When you are done, bring them all to me. Let me know if you need another keycard.");
			end
			e.other:SummonItem(13844); -- Shiny Card (lore: one at a time)
		elseif(fac == 5) then
			e.self:Say("You must show a greater allegiance to the Gemchoppers before we can speak with you. Search the hills for rogue clockworks. Captain Compolten shall accept two of their blackboxes and you shall prove your loyalty to our hall."); -- P2002 Manik_Compolten.lua; same line as Baxok Curhunter in EverQuest.chm
		else
			e.self:Say("You are lucky I do not cut you in half right where you stand. Your actions so far have proven you an enemy to the Gemchoppers. Leave while you still can!"); -- P2002 Manik_Compolten.lua
		end
	elseif(e.message:findi("experienced fighter")) then
		e.self:Say("Good. I require your talents to destroy rogue clockworks. After we sent the clockworks to destroy the Asylum of the Mad we found some of the clockworks went haywire and never returned. We must destroy them, not for the safety of the people, but to keep our technology from falling into the hands of any other nation. Go to the Steamfont Mountains and return their rogue blackboxes to me.");
	elseif(e.message:findi("clockwork")) then
		e.self:Say("The clockworks were developed by the Eldritch Collective. They are used as our policing force in Ak'Anon. They come in many series. The letter following their number is the series model.");
	elseif(e.message:findi("bull smasher")) then
		e.self:Say("The war hammer, Bull Smasher was crafted by our great blacksmiths and tinkers. It is not magical, but it is weighted to perform for only the short of stature. Certainly an item like Bull Smasher could only be crafted by gnomes.");
	elseif(e.message:findi("meldrath")) then
		e.self:Say("Meldrath is the mad gnome. He used to be a member of the Eldritch Collective. Some say he lost his mind while he was working on a formula he obtained from other worlds. He used to lead the cult called the Asylum of the Mad.");
	elseif(e.message:findi("asylum")) then
		e.self:Say("The Asylum of the Mad was formed by the mad gnome, Meldrath. Under his direction, they were trying to build some giant mechanical titan. We recently sent all of our clockworks into the Steamfont Mountains to destroy their evil cult.");
	end
end

-- Blackboxes XIIC, XXVIC, XVIIC and XXVIIC
local c_series_boxes = { [13212] = true, [13211] = true, [13213] = true, [13214] = true };

local function has_c_series_box(trade)
	for i = 1, 4 do
		local inst = trade["item" .. i];
		if(inst.valid and c_series_boxes[inst:GetID()]) then
			return true;
		end
	end
	return false;
end

function event_trade(e)
	local item_lib = require("items");
	if(item_lib.check_turn_in(e.trade, {item1 = 13208,item2 = 13208})) then -- 2x Rusted Blackbox
		e.self:Say("Excellent work! You were born to be a warrior. Here is a little bonus for the good job.");
		e.other:AddEXP(1000);
		e.other:GiveCash(1,3,1,2);
		e.other:Faction(255,3,0); 	-- gem choppers
		e.other:Faction(333,3,0); 	-- King ak'anon
		e.other:Faction(288,10,0); 	-- Merchants of Ak'Anon
		e.other:Faction(1604,-10,0); 	-- Clan Grikbar
		e.other:Faction(238,-10,0); 	-- Dark Reflection
		e.other:Ding();
	elseif (e.other:GetFaction(e.self) <= 4 and item_lib.check_turn_in(e.trade, {item1 = 13212, item2 = 13211, item3 = 13213, item4 = 13214})) then -- amiable or better, else returned
		e.self:Say("Ah!! I see you had no problem finding all of the C series clockworks. Good work. Here. Take this blackbox. We received it from Clockwork 27C. Take it to Jogl Doobraugh. He is the operator of the only blackbox definer in Ak'Anon. He is out at the windmills checking on their operation.");
		e.other:SummonItem(13209);
		e.other:GiveCash(6,0,0,0); 	-- 6 copper (wiki: Series_C_Black_Boxes)
		e.other:Faction(255,1,0); 	-- gem choppers
		e.other:Faction(333,1,0); 	-- King ak'anon
		e.other:Faction(288,1,0); 	-- Merchants of Ak'Anon
		e.other:Faction(1604,-1,0); 	-- Clan Grikbar
		e.other:Faction(238,-1,0); 	-- Dark Reflection
		e.other:AddEXP(5000);
		e.other:Ding();
	elseif (e.other:GetFaction(e.self) <= 4 and item_lib.check_turn_in(e.trade, {item1 = 13215})) then -- Rusted Blackbox (Red V); amiable or better, else returned
		e.self:Say("This is fabulous news!! You have done well, young one. Here, then, is your reward for a job well done."); -- EverQuest.chm, Quests\Ak'Anon\Red_5.htm
		e.other:SummonItem(eq.ChooseRandom(13219, 13219, 13220, 13220, 1013, 1018, 1015, 1019, 1022, 1023, 1024, 1017, 1016, 1020, 1014, 1021));
		e.other:Faction(255,1,0); 	-- gem choppers
		e.other:Faction(333,1,0); 	-- King ak'anon
		e.other:Faction(288,1,0); 	-- Merchants of Ak'Anon
		e.other:Faction(1604,-1,0); 	-- Clan Grikbar
		e.other:Faction(238,-1,0); 	-- Dark Reflection
		e.other:AddEXP(5000);
		e.other:Ding();
		e.other:GiveCash(1,3,0,0);
	elseif (e.other:GetFaction(e.self) <= 4 and has_c_series_box(e.trade)) then
		e.self:Say("There are a total of four C series clockworks."); -- EverQuest.chm, Series_C_Black_Boxes.htm; incomplete set, returned below
	end
	item_lib.return_items(e.self, e.other, e.trade)
end
