--#############
--#Quest Name: Sir Morgan's Armor
--#Author: Blaz
--#NPCs Involved: 1
--#Items Involved: 5 Gold for a random reward
--#################

-- PLACEHOLDER: the wiki and EverQuest.chm list a "1st level spell scroll" among his rewards without naming it.
-- These are the scrolls that some class can use at level 1.
local LEVEL_1_SCROLLS = {
	15014,15026,15040,15041,15050,15054,15093,15200,15201,15202,15203,15205,
	15207,15208,15209,15210,15211,15213,15221,15224,15225,15235,15237,15238,
	15239,15240,15241,15242,15266,15267,15285,15286,15287,15288,15289,15310,
	15311,15331,15338,15339,15340,15341,15342,15343,15372,15373,15374
};

-- Grid 115 is a patrol (type 3): waypoint 0 is his spot next to Wimbley, 27 the Highpass end of the road.
-- He walks out and runs back, so running means that he is on his way home.
function event_waypoint_arrive(e)
	if(e.wp == 0) then
		e.self:SetRunning(false);
		e.self:Say("Hello, Wimbley, old chap!");
	elseif(e.wp == 26 and not e.self:IsRunning()) then
		e.self:Say("Almost there...");
	elseif(e.wp == 27) then
		e.self:Say("Well, here we are! It is just a short jaunt through the pass ahead. Just remember to take the high road. I'm off, then. Good luck!");
		e.self:SetRunning(true);
	end
end

function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Hail, traveler! Might I escort you through to Highpass? The path ahead is filled with giants and many other hungry beasts. I assure you, you will be safe with me. I must admit, I am quite experienced in the ways of the warrior. Do you [wish an escort] or will you [travel alone]?");
	elseif(e.message:findi("an escort")) then
		e.self:Say("I shall be honored to escort you to Highpass, but you shall have to wait for a spell. I make trips every few hours. I also would be grateful to any who wish to donate gold coins to the upkeep of my armor. The rains in the plains cause much rusting.");
	elseif(e.message:findi("travel alone")) then
		e.self:Say("Then, good luck to you! May your faith protect you. Or at the very least, guide you to a grand afterlife.");
	end
end

function event_combat(e)
	if(e.joined) then
		e.self:Say("Squire Wimbley!!  Quickly to my side!!");
	end
end

function event_death_complete(e)
	e.self:Say("The people of the Plains of Karana will avenge my death!");
end

function event_trade(e)
	local item_lib = require("items");

	if(item_lib.check_turn_in(e.trade, {gold = 5})) then
		e.self:Say("What a grand donation!! You must be a rich noble to be making such a donation. Here, I am but a simple warrior, but I found this lying on the highway to Highpass Hold. The lifeless corpse next to it had no more need of it.");
		local scroll = LEVEL_1_SCROLLS[math.random(#LEVEL_1_SCROLLS)];
		e.other:SummonItem(eq.ChooseRandom(2106,2112,2041,13944,2307,13829,1331,17002,7012,8306,10006,10019,5013,5019,5021,5022,6011,5023,7007,7008,scroll)); --Patchwork cloak, Patchwork boots, Rusty Weapons, Silver Earring, Bloodstone, Halfling knife, Bronze Dagger, Belt pouch, Damask cap, Mountain Lion Cape, Highkeep Flask, Snakeskin Mask, Drom's Champagne, level 1 spell scroll
		e.other:Ding();
		e.other:Faction(262,1,0); -- Guards of Qeynos
		e.other:Faction(345,1,0); -- Karana Residents
		e.other:Faction(341,1,0); -- Priests of Life
		e.other:Faction(280,1,0); -- Knights of Thunder
		e.other:AddEXP(500);
	end
	item_lib.return_items(e.self, e.other, e.trade)
end

-- END of FILE Zone:eastkarana  ID:15048 -- Sir_Morgan
