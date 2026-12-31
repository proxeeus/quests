---- Quest: Interrogator's Badge (Badge #2)
-- He walks to the hermit's house, questions Theodore Exanthem (14146) there and goes on to the druid ring, where Morley and Markus appear.
-- He walks by move_to and not on a grid: a pause on a grid makes the same waypoint arrive again.

local THEODORE = 14146;
local MORLEY = 14147;
local MARKUS = 14127;
local SERVANT = 14140;
local GHOUL = 14148;

local BRIEFING = {
	{"Emote", "coughs, 'a little muscle I guess you would say.'"},
	{"Say", "Nevertheless, we have an important job to do. There is a man by the name of Theodore Exanthem who is a known member of the Bloodsaber cult. He fled from Qeynos some time ago and we have been hot on his tail ever since."},
	{"Say", "We have tracked this man down and we now know his whereabouts. However, we have bigger fish to fry today then just this low life. Theodore knows the location of two other individuals also suspected of hiding out here in the plains."},
	{"Say", "Sadly, these fiends were the two that slipped into Surefall Glade and poisoned the waters there. Though the druids were able to quickly combine their efforts and neutralize the toxins with their magicks, grievous damage was done none the less. Two of the great protectors of the hills and the glade, Holly Windstalker and Cros Treewind, became seriously ill as did one of the glade's sacred bears."},
	{"Say", "Holly and Cros, sickened as they were, removed themselves from the Hills to weather out their illness and to keep the disease from spreading further. During their absence, the Bloodsabers were easily able to traffic in the materials needed to complete their terrible work."},
	{"Emote", "shakes his head sadly and says, 'Tragically, Cros Treewind was attacked by one of the sacred bears which was maddened by its illness. In his weakened state Cros was unable to defend himself and was killed by this defiled grizzly, one of the very creatures he was sworn to protect.'"},
	{"Say", "So our goal is to pry the information we need from Theodore Exanthem so that we may bring these two fugitives to justice. After getting him to comply, you are to collect a confession from Theodore and have him lead us to the two fugitives. Give me Theodore's confession and the heads of these two fugitives and you shall have your badge."},
	{"Say", "I believe I know where we can find him. Follow me please."}
};

local name; -- who handed in the briefing
local step; -- 0 idle, 1 briefing, 2 on the way to the house, 3 at the house, 4 on the way to the ring, 5 at the ring
local said; -- lines of the briefing said so far

-- Morley, the servants and the ghoul also have ordinary spawn points at the druid ring. Removing one of those would switch its spawn point
-- off, so only what this quest spawned goes.
local function clear_event()
	local quest_npcs = {[THEODORE] = true, [MORLEY] = true, [MARKUS] = true, [SERVANT] = true, [GHOUL] = true};
	local npc_list = eq.get_entity_list():GetNPCList();
	for npc in npc_list.entries do
		if(quest_npcs[npc:GetNPCTypeID()] and npc:GetSpawnPointID() == 0) then
			npc:Depop();
		end
	end
end

function event_spawn(e)
	step = 0;
	said = 0;
end

function event_trade(e)
	local item_lib = require("items");

	if(step == 0 and item_lib.check_turn_in(e.trade, {item1 = 18292})) then -- Interrogator's Briefing
		e.self:Say("I see you wish to become an interrogator. This is not a duty for the weak of heart you know. This job sometimes requires...");
		e.other:SummonItem(2344); -- Confession Document
		e.other:AddEXP(1000);
		clear_event(); -- leftovers of an earlier attempt
		name = e.other:GetName();
		step = 1;
		said = 0;
		eq.set_timer("brief",10000);
		eq.set_timer("give_up",20 * 60 * 1000);
	elseif(item_lib.check_turn_in(e.trade, {item1 = 2390, item2 = 2391, item3 = 2395})) then -- Head of Markus Cachexia, Head of Morley Murrain, Theodore's Confession
		e.self:Say("Excellent work, you did just fine today. You'll make a fine interrogator. Talk to Vegalys about [advancing further].");
		e.other:SummonItem(2387); -- Interrogator's Badge
		e.other:Ding();
		e.other:AddEXP(5000);
	end
	item_lib.return_items(e.self, e.other, e.trade)
end

function event_timer(e)
	if(e.timer == "brief") then
		said = said + 1;
		local line = BRIEFING[said];
		if(line[1] == "Say") then
			e.self:Say(line[2]);
		else
			e.self:Emote(line[2]);
		end
		if(said == #BRIEFING) then
			eq.stop_timer("brief");
			step = 2;
			eq.move_to(-2767,-5467,0,136,true); -- the hermit's house
		end
	elseif(e.timer == "give_up") then
		eq.stop_timer("give_up");
		clear_event();
		eq.depop_with_timer();
	end
end

-- also called at the end of a move_to
function event_waypoint_arrive(e)
	if(step == 2) then
		step = 3;
		e.self:Say("Theodore Exanthem by order of the Council of Qeynos and his lordship Antonius Bayle, I order you to come out of there immediately!");
		eq.unique_spawn(THEODORE,0,0,-2680,-5465,0,384);
	elseif(step == 4) then
		step = 5;
		eq.unique_spawn(MORLEY,0,0,-3287,-6040,0,56);
		eq.unique_spawn(MARKUS,0,0,-3280,-6050,0,62);
		eq.spawn2(SERVANT,0,0,-3285,-6075,0,156);
		eq.spawn2(SERVANT,0,0,-3333,-6055,0,0);
		eq.spawn2(GHOUL,0,0,-3306,-6056,0,132);
		eq.signal(THEODORE,7,2000);
	end
end

function event_signal(e)
	if(e.signal == 1) then
		e.self:Say("Theodore Exanthem, you will [take us to the location] of Marcus Cachexia and Morley Murrain immediately.");
		eq.signal(THEODORE,1,5000);
	elseif(e.signal == 2) then
		e.self:Say("Vile beast! You are withholding information on two men guilty of terrible atrocities, not the least of which was causing the death of one of Qeynos' most respected and well known citizens, Cros Treewind! As an Interrogator I am authorized to use physical force if necessary.");
		eq.signal(THEODORE,2,5000);
	elseif(e.signal == 3) then
		e.self:Say("[Take us to the location] of Markus Cachexia and Morley Murrain!");
		e.self:DoAnim(8);
		eq.signal(THEODORE,3,300);
	elseif(e.signal == 4) then
		e.self:Say("Take us to Markus Chachexia and Morley Murrain this instant or I'll turn you over to my friend here who appears to be much stronger then I am!");
		eq.signal(THEODORE,4,5000);
	elseif(e.signal == 5) then
		e.self:Emote("smiles and says, 'Well, I'm getting tired. Why don't you hit him for a while. Maybe you will be more convincing then I have been.'");
		eq.signal(THEODORE,5,2000);
	elseif(e.signal == 6) then
		e.self:Say("[Take us to the location] of Markus Cachexia and Morley Murrain!");
	elseif(e.signal == 7 and step == 3) then
		step = 4;
		eq.move_to(-3113,-5873,89,136,true); -- above the druid ring
	elseif(e.signal == 8) then
		e.self:Say("Not so fast. If you want your freedom back, sign this confession immediately.");
	elseif(e.signal == 9) then
		e.self:Say(string.format("You are on your own for now, %s. You know what to do -- return to me when the deed is done.",name));
		eq.depop_with_timer();
	end
end
