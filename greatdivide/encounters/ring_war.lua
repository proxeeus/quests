-- 10th Ring War
-- Great Divide

--
-- When Event Starts:
-- - Zone Depops
-- - Extra Dwarf Defenders spawn, they're controllable by giving orders to Zrelik

-- 	A Coldain pre-event meeting will take place near Thurgadin. This is where the player will be given
-- 	the orders to give to Zrelik. Giving those orders start the war proper.

-- - 13 waves of mobs will spawn in succession; each wave will have 
--   a wave master (Captain, General, Warlord) when the wave master 
--   dies; it will start a timer (1min) before the next wave spawns
--	 Transition waves (Captain to General to Warlord, i.e 2 transitions)
--	 will be on a longer timer (5 mins) before the next wave spawns

-- - 14th wave is just Narandi.

-- - There are three locations in which the giants will spawn and
--   start pathing twards Thurgadin.
--
-- Fail Conditions:
-- - Any Giant reaches the final waypoint of their pathing (which is 
--   near Thurgadin).
-- - Seneschal Aldikar dies

-- Win Conditions:
-- Narandi is killed.

-- Extra rewards for each Dwarf general making it out alive.

-- Notes:
-- Spawn Condition 1 is all the regular mobs: Great Divide in a regular state.
-- Spawn Condition 2 is the initial spawn state of the quest NPCs, Kromrif spearmen guarding the various passes, Coldain named, and coldain troops. 
-- Great Divide will be depoped of all regular NPCs save those mentioned
-- Spawn Condition 3 onwards are the waves.
-- Spawn Condition 22 is a set of Kromrif lined-up near Thurgadin in case of Giant victory.

local current_wave_number;

-- Coordinates used by Zrelik's command system
local current_x_position;
local current_y_position;
local current_z_position;

-- Determines if we're in the pre-war state, aka not fully started yet, but the Coldain council "cutscene" is still playing.
local pre_event = true;

-- Those two bools will be used during the pre-event to determine the actions to do with Badain once he reaches both his
-- destinations :
-- Moving to the coldain council will set badain_pre_event_wp_1 to true.
-- Being ordered by Aldikar to retreat to Thurgadin will set badain_pre_event_wp_2 to true.
-- During Waypoint_Arrive:
-- If badain_pre_event_wp_1 == true, it means he reached the council and will need to do the Salute emote.
-- if badain_pre_event_wp_2 == true, Badain will depop.
local badain_pre_event_wp_1 = false;
local badain_pre_event_wp_2 = false;

-- This variable controls the time between waves regular waves; currently 1min.
local wave_cooldown_time = 1 * 60 * 1000;

-- This variable controls the time between major waves (Recruits to Warriors to Veterans); currently 5 mins.
local major_wave_cooldown_time = 5 * 60 * 1000;


-- The final time it'll take to reset Great Divide to it's basic state. 30 minutes is the default.
local stop_event_time	 = 30 * 60 * 1000;

-- How long the player has to give Zrelik the Orders of Engagement, counted from the hand-in to Sentry Badain.
-- After that Great Divide goes back to normal without a war.
local orders_time_limit = 30 * 60 * 1000;

-- Called troops follow Zrelik. They walk back to their posts when he has stood still this many seconds and they
-- have reached him. A new order starts the count again.
local troops_wait_time = 5;

-- The troops that are away from their posts, by entity id: where they were sent (x, y) and how long they have waited there.
local called_troops = {};

-- True from Narandi's death until Great Divide is reset: the officers' posts are then their places near Thurgadin.
local war_won = false;

-- Where the officers stand after a victory, for the extra event rewards.
local victory_posts = {
	[118171] = { x = -44, y = -792, z = 51, h = 230 },	-- Churn_the_Axeman
	[118172] = { x = -37, y = -788, z = 51, h = 230 },	-- Kargin_the_Archer
	[118173] = { x = -27, y = -788, z = 51, h = 230 },	-- Corbin_Blackwell
	[118174] = { x = -17, y = -788, z = 51, h = 230 },	-- Dobbin_Crossaxe
	[118175] = { x =  -7, y = -788, z = 51, h = 230 },	-- Garadain_Glacierbane
};

-- How close the owner of a bot must be to Aldikar to get the orders from him, after ^ring summon.
local orders_range = 100;

-- A bot with a ring contract can start the war too (^ring summon, zone/bot_events.cpp in the server). It has no
-- Declaration of War to hand in: the server leaves the bot (contract_bot) and its owner (contract_owner) on Sentry
-- Badain and signals him. From then on ringtenmaster keeps them as war_bot and war_owner, and the server reads
-- war_bot when Narandi dies: only that bot gets its ring. A war started by a hand-in has neither.
function Set_War_Bot(bot_id, owner_id)
	local master = eq.get_entity_list():GetNPCByNPCTypeID(118170);
	if(not master.valid) then
		return;
	end

	if(bot_id == nil) then
		master:DeleteEntityVariable("war_bot");
		master:DeleteEntityVariable("war_owner");
	else
		master:SetEntityVariable("war_bot", bot_id);
		master:SetEntityVariable("war_owner", owner_id);
	end
end

-- The character id of the player whose bot started this war; nil if it was started by a hand-in.
function War_Owner_ID()
	local master = eq.get_entity_list():GetNPCByNPCTypeID(118170);
	if(master.valid) then
		return tonumber(master:GetEntityVariable("war_owner"));
	end
	return nil;
end

-- Fail_Event is triggered when 
-- Aldikar dies
-- and/or
-- any Kromrif reaches its last checkpoint.
function Fail_Event()

	Set_War_Bot(nil);	-- the bot can start another war for its ring

	-- Signal warlost to despawn thurgadina and spawn Coldain corpses
	eq.signal(118213, 1);
	-- Depop the Dwarf Generals if they are still alive.
	eq.depop_all(118171);	-- Churn_the_Axeman
	eq.depop_all(118172);	-- Kargin_the_Archer
	eq.depop_all(118173);	-- Corbin_Blackwell
	eq.depop_all(118174);	-- Dobbin_Crossaxe
	eq.depop_all(118175);	-- Garadain_Glacierbane
	eq.depop_all(118166);	-- Aldikar
	
	eq.zone_emote(13, "The forces defending the Grand Citadel of Thurgadin have failed, the Kromrif have overrun the first and oldest race.  The age of the dwarf has come to an end...");
	eq.spawn_condition("greatdivide", 0, 1, 0);
	eq.spawn_condition("greatdivide", 0, 2, 0);
	eq.spawn_condition("greatdivide", 0, 3, 0);
	eq.spawn_condition("greatdivide", 0, 4, 0);
	eq.spawn_condition("greatdivide", 0, 5, 0);
	eq.spawn_condition("greatdivide", 0, 6, 0);
	eq.spawn_condition("greatdivide", 0, 7, 0);
	eq.spawn_condition("greatdivide", 0, 8, 0);
	eq.spawn_condition("greatdivide", 0, 9, 0);
	eq.spawn_condition("greatdivide", 0, 10, 0);
	eq.spawn_condition("greatdivide", 0, 11, 0);
	eq.spawn_condition("greatdivide", 0, 12, 0);
	eq.spawn_condition("greatdivide", 0, 13, 0);
	eq.spawn_condition("greatdivide", 0, 14, 0);
	eq.spawn_condition("greatdivide", 0, 15, 0);
	eq.spawn_condition("greatdivide", 0, 16, 0);
	eq.spawn_condition("greatdivide", 0, 17, 0);
	eq.spawn_condition("greatdivide", 0, 18, 0);
	eq.spawn_condition("greatdivide", 0, 19, 0);
	eq.spawn_condition("greatdivide", 0, 20, 0);
	eq.spawn_condition("greatdivide", 0, 21, 0);
	eq.spawn_condition("greatdivide", 0, 22, 1);	-- Kromrifs at Thurgadin Entrance
end

-- Stop_Event is the "technical" function  formally stopping the event (different from a Loss)
-- It's the final routine to be called when the entire event is over, regardless of player outcome.
function Stop_Event()
	Set_War_Bot(nil);

	-- Condition 1 is the general mobs in the zone
	eq.spawn_condition("greatdivide", 0, 1, 1);
	eq.spawn_condition("greatdivide", 0, 2, 0);
	eq.spawn_condition("greatdivide", 0, 3, 0);
	eq.spawn_condition("greatdivide", 0, 4, 0);
	eq.spawn_condition("greatdivide", 0, 5, 0);
	eq.spawn_condition("greatdivide", 0, 6, 0);
	eq.spawn_condition("greatdivide", 0, 7, 0);
	eq.spawn_condition("greatdivide", 0, 8, 0);
	eq.spawn_condition("greatdivide", 0, 9, 0);
	eq.spawn_condition("greatdivide", 0, 10, 0);
	eq.spawn_condition("greatdivide", 0, 11, 0);
	eq.spawn_condition("greatdivide", 0, 12, 0);
	eq.spawn_condition("greatdivide", 0, 13, 0);
	eq.spawn_condition("greatdivide", 0, 14, 0);
	eq.spawn_condition("greatdivide", 0, 15, 0);
	eq.spawn_condition("greatdivide", 0, 16, 0);
	eq.spawn_condition("greatdivide", 0, 17, 0);
	eq.spawn_condition("greatdivide", 0, 18, 0);
	eq.spawn_condition("greatdivide", 0, 19, 0);
	eq.spawn_condition("greatdivide", 0, 20, 0);
	eq.spawn_condition("greatdivide", 0, 21, 0);
	
	eq.spawn_condition("greatdivide", 0, 22, 0);
	
	pre_event = true;
	badain_pre_event_wp_1 = false;
	badain_pre_event_wp_2 = false;
	war_won = false;
	called_troops = {};
	
	current_spawn_condition = 3;
	eq.depop_all(118177);	-- Zrelik
	eq.depop_all(118171);	-- Churn_the_Axeman
	eq.depop_all(118172);	-- Kargin_the_Archer
	eq.depop_all(118173);	-- Corbin_Blackwell
	eq.depop_all(118174);	-- Dobbin_Crossaxe
	eq.depop_all(118175);	-- Garadain_Glacierbane
	eq.depop_all(118166);	-- Aldikar
end

function Win_Event()
	war_won = true;

	-- Signal all remaining Generals to go back near Thurgadin for the extra event rewards
	eq.signal(118171, 20);	-- Churn_the_Axeman
	eq.signal(118172, 20);	-- Kargin_the_Archer
	eq.signal(118173, 20);	-- Corbin_Blackwell
	eq.signal(118174, 20);	-- Dobbin_Crossaxe
	eq.signal(118175, 20);	-- Garadain_Glacierbane
	
	-- Depop remaining Giants in case of victory.
	eq.depop_all(118210);
	eq.depop_all(118209);
	eq.depop_all(118160);
	eq.depop_all(118138);
	eq.depop_all(118156);
	eq.depop_all(118150);
	eq.depop_all(118130);
	eq.depop_all(118120);
	eq.depop_all(118158);
	        
end

function Master_Spawn(e)
  -- The first spawn condition to work with is 3; so 
  -- if we reset the event; we need to reset this to 3
  current_spawn_condition = 3;

  -- Reset all the spawn conditions to a clean state.
  Stop_Event();

end

function Start_Event()
	--eq.spawn_condition("greatdivide", 0, 1, 0); -- move this to #Sentry_Badain
	eq.spawn_condition("greatdivide", 0, 2, 1);

	pre_event = false;
	eq.set_timer('zrelik_position', 2000);	-- Runs on Zrelik: both callers are his events

	if(current_spawn_condition == nil) then
		current_spawn_condition = 3;
	end

	-- Signal the ringtemmaster to spawn the first wave...
	eq.signal(118170, 1);

	-- Spawn the Dwarf Generals with spawn commands 
	-- so they aren't depopped when Narandi is killed
	-- and the zone is reset to normal mode.
	eq.spawn2(118171, 0, 0, 1545, -1070, 320, 368);	-- Churn_the_Axeman
	eq.spawn2(118172, 0, 0, 855, -1093, 32, 375);	-- Kargin_the_Archer
	eq.spawn2(118173, 0, 0, 100, -2880, -150, 509);	-- Corbin_Blackwell
	eq.spawn2(118174, 0, 0, 0, -1090, 20, 252);		-- Dobbin_Crossaxe
	eq.spawn2(118175, 0, 0, -1835,  -570, 69, 147);	-- Garadain_Glacierbane
	eq.spawn2(118166, 0, 0, -111,  0, 98, 253);		-- Aldikar
end

function Zrelik_Say(e)
	current_x_position = e.self:GetX();
	current_y_position = e.self:GetY();
	current_z_position = e.self:GetZ();
	
	if (e.other:Admin() >= 80 and e.other:GetGM()) then
		if (e.message:findi('end')) then
		  Stop_Event();

		  eq.depop_all(118171);	-- Churn_the_Axeman
		  eq.depop_all(118172);	-- Kargin_the_Archer
		  eq.depop_all(118173);	-- Corbin_Blackwell
		  eq.depop_all(118174);	-- Dobbin_Crossaxe
		  eq.depop_all(118175);	-- Garadain_Glacierbane

		elseif (e.message:findi('start')) then
			eq.spawn_condition("greatdivide", 0, 1, 0);	-- force this to replace Sentry Badain's quest trigger, but this should never happen in a normal scenario
			pre_event = false
			e.self:SetRunning(true);
			e.self:SetFollowID(e.other:GetID());
			Start_Event();

		end
	end
	if(e.message:findi("for the dain, attack!") and pre_event == false) then
		e.self:Shout("All able Coldain, come to me at once!");
		eq.signal(118171, 10);
		eq.signal(118172, 10);
		eq.signal(118173, 10);
		eq.signal(118174, 10);
		eq.signal(118175, 10);
		

	elseif(e.message:findi("dobbin assist me!") and pre_event == false) then
		e.self:Shout(eq.ChooseRandom(""..e.other:GetName().." is in need of yer help Dobbin. Bring yer men!","Dobbin, get yer men and c'mere on the double! "..e.other:GetName().." needs ye!"));
		eq.signal(118174, 10);
	elseif(e.message:findi("churn protect me!") and pre_event == false) then
		e.self:Shout("Churn, get yer men and c'mere on the double! "..e.other:GetName().." needs ye!");
		eq.signal(118171, 10);
	elseif(e.message:findi("corbin, attack!") and pre_event == false) then
		e.self:Shout(""..e.other:GetName().." is in need of yer help Corbin. Bring yer men!");
		eq.signal(118173, 10);
	elseif(e.message:findi("garadain to my side!") and pre_event == false) then
		e.self:Shout("Garadain, get yer men and c'mere on the double! "..e.other:GetName().." needs ye!");
		eq.signal(118175, 10);
	end
end

-- Keeps the position that the called troops run to up to date while Zrelik follows the player.
function Zrelik_Timer(e)
	if(e.timer == 'zrelik_position') then
		if(current_x_position == nil or Distance_2D(e.self, current_x_position, current_y_position) > 5) then
			current_x_position = e.self:GetX();
			current_y_position = e.self:GetY();
			current_z_position = e.self:GetZ();
		end
	end
end

function Distance_2D(mob, x, y)
	return math.sqrt((mob:GetX() - x) ^ 2 + (mob:GetY() - y) ^ 2);
end

-- An order from Zrelik: run to him and stay with him.
function Come_To_Zrelik(e)
	called_troops[e.self:GetID()] = { x = current_x_position, y = current_y_position, waited = 0 };
	e.self:SetRunning(true);
	e.self:MoveTo(current_x_position + math.random(1,10), current_y_position + math.random(1,10), current_z_position,0, true);
	eq.set_timer('called', 1000);
end

-- The officers answer an order, but not every time while they are already with Zrelik.
function Officer_Answer(e)
	if(called_troops[e.self:GetID()] == nil) then
		e.self:Shout("Hold 'em off, outlander. We'll be right there!");
	end
end

function Go_To_Post(e)
	eq.stop_timer('called');
	called_troops[e.self:GetID()] = nil;

	e.self:SetRunning(true);
	local post = victory_posts[e.self:GetNPCTypeID()];
	if(war_won and post ~= nil) then
		e.self:MoveTo(post.x, post.y, post.z, post.h, true);
	else
		e.self:MoveTo(e.self:GetSpawnPointX(), e.self:GetSpawnPointY(), e.self:GetSpawnPointZ(), e.self:GetSpawnPointH(), true);
	end
end

-- Runs every second on each called soldier and officer.
function Troops_Timer(e)
	if(e.timer ~= 'called') then
		return;
	end

	local troop = called_troops[e.self:GetID()];
	if(troop == nil) then	-- the event was reset
		eq.stop_timer('called');
	elseif(e.self:IsEngaged()) then	-- the count starts after the fight
		troop.waited = 0;
	elseif(troop.x ~= current_x_position or troop.y ~= current_y_position) then	-- Zrelik has moved on
		Come_To_Zrelik(e);
	elseif(Distance_2D(e.self, troop.x, troop.y) <= 20) then	-- at Zrelik's side (he sends them up to 10 off on each axis)
		troop.waited = troop.waited + 1;
		if(troop.waited >= troops_wait_time) then
			Go_To_Post(e);
		end
	end
end

function Master_Signal(e)
	if (e.signal == 1) then
		eq.stop_timer('orders_time_limit');
		eq.spawn_condition("greatdivide", 0, 3, 1);
	elseif (e.signal == 2) then 
		-- Banter can happen between Aldikar & Narandi
		-- current_spawn_condition == 8 means the END of the first major wave. A longer timer should kick-in to separate it from the next big wave.
		if(current_spawn_condition == 8) then
			eq.signal(118166, 21);	-- start by Aldikar
		-- current_spawn_condition == 12 means the END of the second major wave. A longer timer should kick-in to separate it from the next big wave.
		elseif(current_spawn_condition == 12) then
			eq.signal(118166, 24);	-- start by Aldikar
		end
		
		-- Stop wave timer (if its running)
		eq.stop_timer('wave_cooldown');
		-- Regular waves have wave_cooldown_time, transitions have major_wave_cooldown_time.
		if(current_spawn_condition == 8 or current_spawn_condition == 12) then
			eq.set_timer('wave_cooldown', major_wave_cooldown_time);
		else
			eq.set_timer('wave_cooldown', wave_cooldown_time);
		end

	elseif(e.signal == 3) then	-- Event Failure
		eq.stop_timer('wave_cooldown');	-- A wave master may be dead already: no further wave
		Fail_Event();
		eq.set_timer("stop_event", stop_event_time);
	elseif(e.signal == 4) then	-- Event Success
		Win_Event();
		eq.set_timer("stop_event", stop_event_time);
	elseif(e.signal == 5) then	-- Sentry Badain got the Declaration of War
		eq.set_timer('orders_time_limit', orders_time_limit);
	end
end

function Master_Timer(e)
	if (e.timer == 'wave_cooldown') then
		eq.stop_timer(e.timer);

		current_spawn_condition = current_spawn_condition + 1;

		eq.spawn_condition("greatdivide", 0, current_spawn_condition, 1);
		-- Banter can happen at the beginning of a wave
		if(current_spawn_condition == 9) then
			eq.signal(118126, 23);	-- Start with Narandi
		elseif(current_spawn_condition == 13) then
			eq.signal(118126, 26);	-- Blahblah Narandi
		end
		current_wave_number = current_spawn_condition;
	elseif(e.timer == "stop_event") then	-- Global Stop Event
		eq.stop_timer(e.timer);
		Stop_Event();
	elseif(e.timer == 'orders_time_limit') then
		eq.stop_timer(e.timer);
		if(pre_event == true) then	-- nobody gave Zrelik the orders
			Stop_Event();
		end
	end
end

function Seneschal_Spawn(e)
	if(pre_event == false) then
		e.self:Shout("Good citizens of Thurgadin, hear me! Our city, our people, our very lives are in danger this day. The Kromrif are at this very moment marching towards us in an offensive they hope will bring about our demise...");
		e.self:Shout("I hereby command, by authority of Dain Frostreaver the Fourth, that all able bodied Coldain fight to the death in defense of our land. Children, disabled citzens, and unseasoned travellers are advised to evacuate immediately!");
		e.self:Shout("My fellow soldiers, take heart! For we are not alone in this endeavor. One among us, an outlander, has earned the title Hero of the Dain for valiant service to our people. This newcomer has brought with him allies that will fight alongside you to help bring about our victory.");
		e.self:Shout("My friends... Brell did not place us here so many centuries ago to be slaughtered by these heathens. Nor did our forefather, Colin Dain, sacrifice himself simply to have us fail here now. Through these events we were brought to this day to test our strength and our faith.");
		e.self:Shout("Will we be shackled together to slave away in Kromrif mines or will we stand united and feed these beasts Coldain blades? By Brell, I promise you, it is better to die on our feet than to live on our knees!");
		e.self:Shout("TROOPS, TAKE YOUR POSITIONS!!");
		eq.signal(118126, 20);	-- Banter with fake Narandi
	end
end

function Seneschal_Death(e)
	-- Event Fail
	-- Signal ringten to trigger Fail_Event and launch the reset timer.
	eq.signal(118170, 3);
end

function Seneschal_Signal(e)
	-- Narandi's Death
	if (e.signal == 1) then	
		e.self:Shout("Outlander! You've done it! The Kromrif invasion has been frustrated! Bring me the head of Narandi and your Hero's ring.");
	elseif(e.signal == 2 and pre_event == true) then
		e.self:Say("Very well, Garadain, the eastern post is yours. I'll place Kargin and his bowmen on the hill to the west, and Churn, you'll station your troops up near the caves just past them.");
		eq.signal(118171, 1);	-- Prompt an answer from Churn_the_Axeman
	elseif(e.signal == 3 and pre_event == true) then
		e.self:Say("Perfect timing outlander, please be seated and listen carefully. Badain, yer dismissed.");
		eq.signal(118214, 2);	-- Prompt an answer from Badain, who will leave the meeting.
	elseif(e.signal == 4 and pre_event == true) then
		e.self:Say("We knew the day might come when the Kromrif would discover the location of our beloved city. It was only prudent for there to be a plan for such a circumstance. In light of recent developments, however, our plans have been adjusted. Outlander, the Dain has appointed you to lead our armies in defense of Thurgadin.");
		e.self:Say("I will stand here with a handful of men as a final line of defense. Should I fall, all will be lost. You will have these men and their soldiers to command. Use them wisely, you will be richly rewarded if your forces are able to keep them alive.");
		e.self:Say("Garadain will post his men in the gorge to the east. Churn and his men will await your command in the caves to the west. Dobbin will have his forces at the ready in the clearing directly south of here near the towers. If any Kromrif make it to his vicinity he and his men will attack with or without your command.");
		e.self:Say("Lastly, Corbin will hide his men in the worm caves to the south, call on him for a surprise attack. Remember where these men are stationed, outlander. Should they call out for help you may wish to send some of your people to aid them.");
		e.self:Say("The leader of this invasion is a powerful Kromrif named Narandi. Rumor has it that he is more powerful than any ten of his peers. He must fall. When he is slain you must show his head and the ninth ring to me.");
		e.self:Say("Scout Zrelik here will follow you and serve as your herald. He will relay your orders to the troops. Show me your ninth ring now to verify your identity and I will give you the orders to memorize.");
		if(War_Owner_ID() ~= nil) then	-- the bot has shown its ring: its owner gets the orders
			eq.set_timer('contract_orders', 5000);
		end
	elseif(e.signal == 20) then
		e.self:Shout("You'll be begging Brell for forgiveness by the day's end, vile beast!");
		eq.signal(118126, 21);	-- Banter with Narandi
	elseif(e.signal == 21) then
		e.self:Shout("Outlander, our scouts report no more Kromrif for the time being. Resurrect your fallen and heal your wounded. I have a feeling we haven't seen the last of them.");
		eq.signal(118126, 22);	-- Banter with Narandi after first wave
	elseif(e.signal == 22) then
		e.self:Shout("Pay no attention to his babbling, outlander. It is our destiny to emerge victorious. Prepare your army for glorious battle!");
	elseif(e.signal == 23) then
		e.self:Shout("Enough! Show yourself coward! Your blasphemous words shall be etched upon your spacious brow. All will mock you for generations to come. Your own god will forsake you when he witnesses your defeat here today!");
		eq.signal(118126, 24);	-- Banter with Narandi & launch the 2nd wave
	elseif(e.signal == 24) then
		e.self:Shout("Well fought, friends! May the piles of Kromrif corpses strike fear in the hearts of our overgrown enemies."); -- Banter with Narandi after 2nd wave.
		eq.signal(118126, 25);	-- Continue banter
	elseif(e.signal == 25) then
		e.self:Shout("It is your misguided beliefs that made this war necessary. Now you feel the sting of your errors. Return to Kael and preach the doctrine of Brell Serilis in hopes that your people may someday be spared.");
	end
end

function Give_Orders(e, player)
	player:SummonItem(18511);	-- Orders of Engagement
	e.self:Say("Commit these orders to memory, "..player:GetName()..", have them ready to speak at a moment's notice. When you are finished memorizing, repeat them to me. Tell your soldiers to prepare themselves. When the orders are handed to Zrelik we will take up our positions.");
end

-- After ^ring summon: the orders for the bot's owner, as soon as they are at the council.
function Seneschal_Timer(e)
	if(e.timer == 'contract_orders') then
		local owner_id = War_Owner_ID();
		if(pre_event == false or owner_id == nil) then
			eq.stop_timer(e.timer);
			return;
		end

		local owner = eq.get_entity_list():GetClientByCharID(owner_id);
		if(owner.valid and Distance_2D(e.self, owner:GetX(), owner:GetY()) <= orders_range) then
			eq.stop_timer(e.timer);
			if(owner:CountItem(18511) == 0) then
				Give_Orders(e, owner);
			end
		end
	end
end

-- The same owner can ask for the orders again if they are lost.
function Seneschal_Say(e)
	if(e.message:findi("hail") and pre_event == true and War_Owner_ID() == e.other:CharacterID() and e.other:CountItem(18511) == 0) then
		Give_Orders(e, e.other);
	end
end

function Seneschal_Trade(e)
	local item_lib = require("items");
	if (item_lib.check_turn_in(e.trade, {item1 = 1739, item2 = 30369})) then	-- Narandi's Head x1, Coldain Ring #9 x1
		e.self:Emote("unsheathes a knife and shaves the beard from Narandi's face and returns the head to you, 'The Dain will require the beard for his trophy room, please accept this ring on his behalf. May its effect aid you as you have aided us. Be certain to present the ring to the Dain when you're in town. If you remain an ally he will be most gracious, but be warned, if you fall from his good graces he will keep the ring.'");
		e.other:Faction(405,200,0);
		e.other:Faction(406,200,0);
		e.other:Faction(448,-200,0);
		e.other:Faction(419,-200,0);
		e.other:Ding();
		e.other:AddEXP(200000);
		e.other:SummonItem(1741);	-- Shorn Head of Narandi
		e.other:SummonItem(30385);	-- Ring of Dain Frostreaver IV
	elseif ((item_lib.check_turn_in(e.trade, {item1 = 30369})) and pre_event == true) then	-- Coldain Ring #9 x1
		e.other:SummonItem(30369);	-- Give back Coldain Ring #9
		Give_Orders(e, e.other);
	end
	item_lib.return_items(e.self, e.other, e.trade);
end

function WaveMaster_Death(e)
  -- Send a signal to the ringtenmaster that one of the WaveMasters has 
  -- died; start a 5min timer before the next wave is spawned.
  eq.signal(118170, 2);
end

function Narandi_Spawn(e)
	e.self:Shout("So you have defeated my foot soldiers, now come and face me you vile, filthy dwarven rabble...");
end

function Narandi_Death(e)
	e.self:Say("Rallos! Please accept my soul... I pray that you may find me worthy.");
	eq.signal(118166, 1);	-- Prompt Aldikar for a victory message.
	eq.signal(118170, 4);	-- Signal ringtenmaster of the victory, to start the final repop timer.
end

-- Hand in.: Shorn Head of Narandi (1741)
-- Get back: Crown of Narandi (1746)
-- Get back: Shorn Head of Narandi (1741)
function Churn_Trade(e)
  local item_lib = require("items");
  if (item_lib.check_turn_in(e.trade, {item1 = 1741})) then 
    e.other:SummonItem(1741);
    e.other:SummonItem(1746);

    e.self:Emote("pries a crown from the head of Narandi, 'The halls of Thurgadin will echo with praises to you for as long as we grace the face of this land. May this crown serve you well. Honor through battle!' ");

    e.self:Depop();
  end

  item_lib.return_items(e.self, e.other, e.trade);
end

-- Hand in.: Shorn Head of Narandi (1741)
-- Get back: Eye of Narandi (1745)
-- Get back: Shorn Head of Narandi (1741)
function Kargin_Trade(e)
  local item_lib = require("items");
  if (item_lib.check_turn_in(e.trade, {item1 = 1741})) then 
    e.other:SummonItem(1741);
    e.other:SummonItem(1745);

    e.self:Emote("picks up a stick and hits the back of the dismembered head with all his might, knocking one of its eyes out of the socket, 'Bastard killed my brother! Hope his ghost felt that one!' ");

    e.self:Depop();
  end

  item_lib.return_items(e.self, e.other, e.trade);
end

-- Hand in.: Shorn Head of Narandi (1741)
-- Get back: Earring of the Frozen Skull (1744)
-- Get back: Shorn Head of Narandi (1741)
function Corbin_Trade(e)
  local item_lib = require("items");
  if (item_lib.check_turn_in(e.trade, {item1 = 1741})) then 
    e.other:SummonItem(1741);
    e.other:SummonItem(1744);

    e.self:Emote("unhooks a glowing earring from Narandi's shorn head, 'Hmm, this looks like something special. Take it, " .. e.other:GetName() .. ", you've earned it! Be well.' ");

    e.self:Depop();
  end

  item_lib.return_items(e.self, e.other, e.trade);
end

-- Hand in.: Shorn Head of Narandi (1741)
-- Get back: Faceguard of Bentos the Hero (1743)
-- Get back: Shorn Head of Narandi (1741)
function Dobbin_Trade(e)
  local item_lib = require("items");
  if (item_lib.check_turn_in(e.trade, {item1 = 1741})) then 
    e.other:SummonItem(1741);
    e.other:SummonItem(1743);
	-- Made-up text, still better than whatever it was about Tanaan before.
    e.self:Emote("removes a protective mask from the severed head, and returns both items to you, 'Congratulations, "..e.other:GetName()..". Thurgadin and all Coldains are safe thanks to you and your friends. May Brell protect and watch over you! Fare thee well.");

    e.self:Depop();
  end

  item_lib.return_items(e.self, e.other, e.trade);
end

-- Hand in.: Shorn Head of Narandi (1741)
-- Get back: Choker of the Wretched (1742)
-- Get back: Shorn Head of Narandi (1741)
function Garadain_Trade(e)
  local item_lib = require("items");
  if (item_lib.check_turn_in(e.trade, {item1 = 1741})) then 
    e.other:SummonItem(1741);
    e.other:SummonItem(1742);

    e.self:Emote("removes a choker from the severed head and returns both items to you, 'Congratulations on your victory, " .. e.other:GetName() .. ". I couldn't have done a better job myself. May Brell protect and watch over you and your friends. Farewell.'");

    e.self:Depop();
  end

  item_lib.return_items(e.self, e.other, e.trade);
end

function Zrelik_Trade(e)
	local item_lib = require("items");
	-- Only before the war: a second set of orders would start it again.
	if (pre_event == true and item_lib.check_turn_in(e.trade, {item1 = 18511})) then
		e.self:Say("At yer service, "..e.other:GetName()..". Remember now, before issuing me an order ya must disengage from any combat and be sure yer speakin to me. I advise you to avoid combat at all costs, your leadership is crucial.");
		e.self:SetRunning(true);
		e.self:SetFollowID(e.other:GetID());
		-- Final manual depop of all Council NPCs before kicking off the main War Event.
		eq.depop_all(118171);	-- Churn_the_Axeman
		eq.depop_all(118172);	-- Kargin_the_Archer
		eq.depop_all(118173);	-- Corbin_Blackwell
		eq.depop_all(118174);	-- Dobbin_Crossaxe
		eq.depop_all(118175);	-- Garadain_Glacierbane
		eq.depop_all(118166);	-- Aldikar
		
		Start_Event();
	end
	item_lib.return_items(e.self, e.other, e.trade);
end

function Giants_Spawn(e)

	--e.self:Shout(string.format("DEBUG: Doing Phase %s", current_wave_number));

end

function Badain_Spawn(e)
	e.self:Say("Excellent! All of your commanders have reported to the Dain, and none too soon mind you. We are getting reports of Kromrif troop movement in the area and final preparations must be made. Follow me and the Seneschal will brief you.");
	
	-- Spawn the Coldain Council
	eq.spawn2(118171, 0, 0, -120, -536, 74, 340);	-- Churn_the_Axeman
	eq.spawn2(118172, 0, 0, -116, -543, 73, 368);	-- Kargin_the_Archer
	eq.spawn2(118173, 0, 0, -121, -568, 71, 438);	-- Corbin_Blackwell
	eq.spawn2(118174, 0, 0, -134, -580, 70, 481);	-- Dobbin_Crossaxe
	eq.spawn2(118175, 0, 0, -149, -582, 70, 6);		-- Garadain_Glacierbane
	eq.spawn2(118166, 0, 0, -145, -547, 73, 185)	-- Seneschal Aldikar
	eq.spawn2(118177, 0, 0, -129, -528, 74, 311)	-- Zrelik
	
	badain_pre_event_wp_1 = true;
	e.self:MoveTo(-144, -534, 76,263, true);
end

-- Sentry Badain calls the council. Both ways to start the war come here.
function Start_Council(e, name)
	e.self:Emote("breathes deeply and blows into an ornate horn. The sound echos through the mountain pass. All local inhabitants scurry to take cover.");
	e.self:Say("I'll be right with you, "..name..".");
	eq.spawn2(118214, 0, 0,141,-1086, 20, 507);	-- Force #Sentry_Badain to spawn (not on any spawn_conditions to prevent depops) and start the pre-war event
	eq.spawn_condition("greatdivide", 0, 1, 0);
	eq.signal(118170, 5);	-- Start the time limit for the orders
	e.self:Depop(true);
end

-- ^ring summon: a bot starts its own war.
function Badain_Contract(e)
	if(e.signal ~= 1) then
		return;
	end

	local bot_id = e.self:GetEntityVariable("contract_bot");
	local owner_id = e.self:GetEntityVariable("contract_owner");
	e.self:DeleteEntityVariable("contract_bot");
	e.self:DeleteEntityVariable("contract_owner");

	local owner = eq.get_entity_list():GetClientByCharID(tonumber(owner_id) or 0);
	if(bot_id == "" or not owner.valid) then
		return;
	end

	Set_War_Bot(bot_id, owner_id);
	Start_Council(e, owner:GetName());
end

-- Giving Sentry Badain the Declaration of War & the Ring #9 triggers a pre-event where a council of Coldains
-- will take place near Thurgadin.
function Badain_Trade(e)
	local item_lib = require("items");
	if (item_lib.check_turn_in(e.trade, {item1 = 1567, item2 = 30369})) then	-- Declaration of War x1, Coldain Ring #9 x1
		e.other:SummonItem(30369);	-- Give back Ring #9
		Set_War_Bot(nil);	-- a player's own war: no bot gets a ring
		Start_Council(e, e.other:GetName());
	end
	item_lib.return_items(e.self, e.other, e.trade);
end

function Badain_Waypoint(e)
	if(badain_pre_event_wp_1 == true) then
		eq.set_timer('badain_salute', 2000);
	elseif(badain_pre_event_wp_2 == true) then
		e.self:Depop(true);
	end
end

function Badain_Timer(e)
	if (e.timer == 'badain_salute') then
		eq.stop_timer(e.timer);
		e.self:DoAnim(67);
		-- Start the Coldain Council Convo with Garadain_Glacierbane.
		eq.signal(118175, 1);
	elseif(e.timer == 'badain_dismissed') then
		eq.stop_timer(e.timer);
		eq.set_timer('badain_leave', 2000);
	elseif(e.timer == 'badain_leave') then
		eq.stop_timer(e.timer);
		e.self:DoAnim(67);
		e.self:Say("Sir, yessir!");
		badain_pre_event_wp_1 = false;
		badain_pre_event_wp_2 = true;
		e.self:MoveTo(-130, -92, 94,19, true);
		-- Resume the Council Convo with Aldikar
		eq.signal(118166, 4);
	end
end

function Badain_Signal(e)
	if(e.signal == 1 and pre_event == true) then
		e.self:Say("Excuse me, Seneschal Aldikar, you instructed me to report to you when the outlander returned. I have brought him.");
		eq.signal(118166, 3);	-- Prompt an answer from Aldikar
	elseif(e.signal == 2 and pre_event == true) then
		eq.set_timer('badain_dismissed', 2000);
	end
	
end

function Garadain_Signal(e)
	if(e.signal == 1 and pre_event == true) then
		e.self:Say("With all due respect, Seneschal, I feel my men are best suited for the eastern post. If the outlander has rounded up enough soldiers to hold 'em off from the south then they'll definitely test us in the gorge. We'll be needin' a solid defense there.");
		eq.signal(118166, 2);	-- Prompt an answer from Aldikar
	elseif(e.signal == 10) then
		Officer_Answer(e);
		eq.signal(118135, 10);	-- Signal Royal Clerics to come to the rescue
		eq.signal(118151, 10);
		Come_To_Zrelik(e);
	elseif(e.signal == 20) then	-- Victory
		Go_To_Post(e);
	end
end

function Churn_Signal(e)
	if(e.signal == 1 and pre_event == true) then
		e.self:Say("Understood sir.");
		eq.signal(118214, 1);	-- Prompt an answer from Badain
	elseif(e.signal == 10) then
		Officer_Answer(e);
		eq.signal(118161, 10);	-- Signal Royal Axemen to come to the rescue
		Come_To_Zrelik(e);
	elseif(e.signal == 20) then	-- Victory
		Go_To_Post(e);
	end
end

function Dobbin_Signal(e)
	if(e.signal == 10) then
		Officer_Answer(e);
		eq.signal(118211, 10);	-- Signal Royal Guards to come to the rescue
		eq.signal(118134, 10);	
		Come_To_Zrelik(e);
	elseif(e.signal == 20) then	-- Victory
		Go_To_Post(e);
	end
end

function Corbin_Signal(e)
	if(e.signal == 10) then
		Officer_Answer(e);
		eq.signal(118140, 10);	-- Signal Royal Soldiers to come to the rescue
		eq.signal(118131, 10);	
		Come_To_Zrelik(e);
	elseif(e.signal == 20) then	-- Victory
		Go_To_Post(e);
	end
end

function Kargin_Signal(e)
	if(e.signal == 10) then
		Officer_Answer(e);
		eq.signal(118141, 10);	-- Signal Royal Archers to come to the rescue
		eq.signal(118212, 10);	
		Come_To_Zrelik(e);
	elseif(e.signal == 20) then	-- Victory
		Go_To_Post(e);
	end
end

-- Add a bit of diversity to male & female coldains :-)
function Coldains_Spawn(e)
	local randomface = require("random_face");
	randomface.RandomFace(e.self, eq);
end

function Coldains_Signal(e)
	if(e.signal == 10) then
		Come_To_Zrelik(e);
	end
end

-- This function will check the current waypoint reached by any Kromrif.
-- If the last waypoint for a given grid is reached, it means failure and will trigger the end of the event.
function Giants_Waypoint(e)
	if(e.self:GetGrid() == 59) then 	-- grid 59 goes from number 1 to 8
		if(e.wp == 8) then
			-- Signal ringten to trigger Fail_Event and launch the reset timer.
			eq.signal(118170, 3);
		end
	elseif(e.self:GetGrid() == 60) then	-- grid 60 goes from number 1 to 5
		if(e.wp == 5) then
			-- Signal ringten to trigger Fail_Event and launch the reset timer.
			eq.signal(118170, 3);
		end
	elseif(e.self:GetGrid() == 61) then	-- grid 61 goes from number 1 to 4
		if(e.wp == 4) then
			-- Signal ringten to trigger Fail_Event and launch the reset timer.
			eq.signal(118170, 3);
		end
	end
end

function Narandi_Banter(e)
	if(e.signal == 20) then
		e.self:Shout("No need to pray to your little God stumpymen, you'll be meeting him in person soon enough!");
		eq.signal(118166, 20);	-- Banter with Aldikar
	elseif(e.signal == 21) then
		e.self:Shout("Kromrif! Form up! Dispatch these tiny fools and destroy Thurgadin. Theres a keg of ice mead waiting for every man back at home.");
	elseif(e.signal == 22) then
		e.self:Shout("Interlopers! You've chosen the wrong side in this war. My warriors will succeed where the young recruits have failed. You shall suffer the same fate as the pathetic vermin you serve. Your heads shall be perched upon our spears along with those of your Coldain friends!");
		eq.signal(118166,22)	-- Continue banter with Aldikar
	elseif(e.signal == 23) then
		e.self:Shout("My warriors approach, I offer you one final opportunity to bow before the might of Rallos Zek. Throw down your weapons and surrender. You will live out your lives in relative peace, rightfully serving your Kromrif masters.");
		eq.signal(118166,23)	-- Continue banter with Aldikar
	elseif(e.signal == 24) then
		e.self:Shout("Warriors! Charge through these pompous fools. Any you manage to capture shall become your personal slaves. The outlanders and the Seneschal must die! Bring me their heads! ");
	elseif(e.signal == 25) then
		e.self:Shout("Silence fool! Speak not of our fallen. They who die honorably in combat earn an eternal rest in the company of our greatest heroes... even Rallos Zek himself!");
		eq.signal(118166, 25);	-- Continue bantering with Aldikar
	elseif(e.signal == 26) then
		e.self:Shout("Enough chatter. Our veterans approach now to finish you. You have been tested and your weaknesses have been assessed. Bid farewell to your dear Thurgadin, those of you who are fortunate enough to survive the slaughter shall make a new home in the Kromrif slave pens!");
		e.self:Shout("Veterans! Be sure that this time we allow none of the stumpymen to escape to create yet another city. This shall be our final war with these unworthy beings. ");
	end
end

function Narandi_Slay(e)
	e.self:Say("One more trophy for my collection! Good riddance, puny one.");
end



function event_encounter_load(e)
	-- General system events
	eq.register_npc_event('ring_war', Event.spawn,          118170, Master_Spawn);
	eq.register_npc_event('ring_war', Event.signal,         118170, Master_Signal);
	eq.register_npc_event('ring_war', Event.timer,          118170, Master_Timer);

	-- Sentry Badain (regular): trigger the War pre-event
	eq.register_npc_event('ring_war', Event.trade,			118067, Badain_Trade);
	eq.register_npc_event('ring_war', Event.signal,			118067, Badain_Contract);
	
	-- Sentry Badain (triggered)
	eq.register_npc_event('ring_war', Event.waypoint_arrive,118214, Badain_Waypoint);
	eq.register_npc_event('ring_war', Event.timer,			118214, Badain_Timer);	
	eq.register_npc_event('ring_war', Event.signal,			118214, Badain_Signal);
	eq.register_npc_event('ring_war', Event.spawn,			118214, Badain_Spawn);

	-- Zrelik: War event starter
	eq.register_npc_event('ring_war', Event.say,            118177, Zrelik_Say);
	eq.register_npc_event('ring_war', Event.trade,          118177, Zrelik_Trade);
	eq.register_npc_event('ring_war', Event.timer,          118177, Zrelik_Timer);

	-- Aldikar
	eq.register_npc_event('ring_war', Event.spawn,          118166, Seneschal_Spawn);
	eq.register_npc_event('ring_war', Event.death_complete, 118166, Seneschal_Death);
	eq.register_npc_event('ring_war', Event.signal,			118166, Seneschal_Signal);
	eq.register_npc_event('ring_war', Event.trade,			118166, Seneschal_Trade);
	eq.register_npc_event('ring_war', Event.timer,			118166, Seneschal_Timer);
	eq.register_npc_event('ring_war', Event.say,			118166, Seneschal_Say);

	-- Misc Giants
	-- Kromrif High Priest
	eq.register_npc_event('ring_war', Event.spawn,		  	118210, Giants_Spawn);
	eq.register_npc_event('ring_war', Event.waypoint_arrive,118210, Giants_Waypoint);
	-- Kromrif Priest
	eq.register_npc_event('ring_war', Event.spawn,		  	118209, Giants_Spawn);
	eq.register_npc_event('ring_war', Event.waypoint_arrive,118209, Giants_Waypoint);
	-- Kromrif Recruit
	eq.register_npc_event('ring_war', Event.spawn,		  	118160, Giants_Spawn);
	eq.register_npc_event('ring_war', Event.waypoint_arrive,118160, Giants_Waypoint);
	-- Kromrif Spearman
	eq.register_npc_event('ring_war', Event.spawn,		  	118138, Giants_Spawn);
	eq.register_npc_event('ring_war', Event.waypoint_arrive,118138, Giants_Waypoint);
	-- Kromrif Veteran
	eq.register_npc_event('ring_war', Event.spawn,		  	118156, Giants_Spawn);
	eq.register_npc_event('ring_war', Event.waypoint_arrive,118156, Giants_Waypoint);
	-- Kromrif Warrior
	eq.register_npc_event('ring_war', Event.spawn,		  	118150, Giants_Spawn);
	eq.register_npc_event('ring_war', Event.waypoint_arrive,118150, Giants_Waypoint);
	
	-- Kromrif Captain's Death & misc
	eq.register_npc_event('ring_war', Event.spawn,		  	118130, Giants_Spawn);
	eq.register_npc_event('ring_war', Event.death_complete, 118130, WaveMaster_Death);
	eq.register_npc_event('ring_war', Event.waypoint_arrive,118130, Giants_Waypoint);
	-- Kromrif General's Death & misc
	eq.register_npc_event('ring_war', Event.spawn,		  	118120, Giants_Spawn);
	eq.register_npc_event('ring_war', Event.death_complete, 118120, WaveMaster_Death);
	eq.register_npc_event('ring_war', Event.waypoint_arrive,118120, Giants_Waypoint);
	-- Kromrif Warlord's Death & misc
	eq.register_npc_event('ring_war', Event.spawn,		  	118158, Giants_Spawn);
	eq.register_npc_event('ring_war', Event.death_complete, 118158, WaveMaster_Death);
	eq.register_npc_event('ring_war', Event.waypoint_arrive,118158, Giants_Waypoint);

	-- Narandi's Death
	eq.register_npc_event('ring_war', Event.death_complete, 118145, Narandi_Death);
	eq.register_npc_event('ring_war', Event.spawn,          118145, Narandi_Spawn);
	eq.register_npc_event('ring_war', Event.slay,			118145, Narandi_Slay);

	-- Loot Mobs
	eq.register_npc_event('ring_war', Event.trade,          118171, Churn_Trade);
	eq.register_npc_event('ring_war', Event.trade,          118172, Kargin_Trade);
	eq.register_npc_event('ring_war', Event.trade,          118173, Corbin_Trade);
	eq.register_npc_event('ring_war', Event.trade,          118174, Dobbin_Trade);
	eq.register_npc_event('ring_war', Event.trade,          118175, Garadain_Trade);
	
	
	eq.register_npc_event('ring_war', Event.signal,			118175, Garadain_Signal);
	eq.register_npc_event('ring_war', Event.signal,         118171, Churn_Signal);
	eq.register_npc_event('ring_war', Event.signal,			118174, Dobbin_Signal);
	eq.register_npc_event('ring_war', Event.signal,			118173, Corbin_Signal);
	eq.register_npc_event('ring_war', Event.signal,			118172, Kargin_Signal);
	
	-- Misc Coldains (Axeman, Soldier, Royal Guard, Archer, Cleric)

	-- Dobbin's Royal Guard Squad
	eq.register_npc_event('ring_war', Event.spawn,			118211, Coldains_Spawn);
	eq.register_npc_event('ring_war', Event.spawn,			118134, Coldains_Spawn);
	eq.register_npc_event('ring_war', Event.signal,			118211, Coldains_Signal);
	eq.register_npc_event('ring_war', Event.signal,			118134, Coldains_Signal);
	
	-- Garadain's Royal Cleric Squad
	eq.register_npc_event('ring_war', Event.spawn,			118135, Coldains_Spawn);
	eq.register_npc_event('ring_war', Event.spawn,			118151, Coldains_Spawn);
	eq.register_npc_event('ring_war', Event.signal,			118135, Coldains_Signal);
	eq.register_npc_event('ring_war', Event.signal,			118151, Coldains_Signal);
	
	-- Corbin's Royal Soldier Squad
	eq.register_npc_event('ring_war', Event.spawn,			118140, Coldains_Spawn);
	eq.register_npc_event('ring_war', Event.spawn,			118131, Coldains_Spawn);
	eq.register_npc_event('ring_war', Event.signal,			118140, Coldains_Signal);
	eq.register_npc_event('ring_war', Event.signal,			118131, Coldains_Signal);
	
	-- Kargin's Royal Archer Squad
	eq.register_npc_event('ring_war', Event.spawn,			118141, Coldains_Spawn);
	eq.register_npc_event('ring_war', Event.spawn,			118212, Coldains_Spawn);
	eq.register_npc_event('ring_war', Event.signal,			118141, Coldains_Signal);
	eq.register_npc_event('ring_war', Event.signal,			118212, Coldains_Signal);
	
	-- Churn's Royal Axeman Squad
	eq.register_npc_event('ring_war', Event.spawn,			118161, Coldains_Spawn);
	eq.register_npc_event('ring_war', Event.signal,			118161, Coldains_Signal);

	-- Officers and soldiers who were called: follow Zrelik, then walk back to their posts
	for _, npc_id in ipairs({118171, 118172, 118173, 118174, 118175, 118211, 118134, 118135, 118151, 118140, 118131, 118141, 118212, 118161}) do
		eq.register_npc_event('ring_war', Event.timer,		npc_id, Troops_Timer);
	end

	-- "False" conversational Narandi
	eq.register_npc_event('ring_war', Event.signal,			118126, Narandi_Banter);
	
end

function event_encounter_unload(e)
  Stop_Event();
end
