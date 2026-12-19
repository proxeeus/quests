
function event_combat(e)
	if(e.joined == true) then
		e.self:Say("The tiny hand of one Watchman shall prove that gnomes can fight with swords as well.");
	end
end

function event_death_complete(e)
	e.self:Say("You will be known as a foe to all in Ak'Anon. My death will not go unnoticed!");
end

function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("It is about time I met up with someone who I can tolerate.  Most of the residents within these plains shun gnomes.  I will happy to leave if I could just find those [pesky skeletons].");
	elseif(e.message:findi("pesky skeletons")) then
		e.self:Say("I was sent here by the Gemchoppers to seek out a pocketful of skeletons.  They are a creation of a one of Ak'Anon's exiled citizens.  He practiced the dark circle of magic and came to find the necromancers of Antonica.  He created and imported undead brownies to this realm.  We must find them to study them.  I can't seem to find them!!  If only I could find a [brave fighter] to assist me.");
	elseif(e.message:findi("brave fighter") and e.other:GetFaction(e.self) <= 4) then
		e.self:Say("Very good. Take this tin box.  Fill each slot with the remains of the tiny undead, should you find them here.  I know not how many there exists, but I am sure that if I return this full tin box shall suffice.  Be quick, I have other matters to to tend to.  I shall depart when next my sun dial points to eight.");
		e.other:SummonItem(17986);
		-- the tiny skeletons (13118) come once, and only if none from an earlier box are still up;
		-- a pair at each of the five points (wiki: "They spawn in five pairs"), the second 5 units off
		if(not eq.get_entity_list():IsMobSpawnedByNpcTypeID(13118)) then
			local points = {
				{-1839, 829, 18},
				{-2149, 1035.1, 18},
				{-1713, 1075, 17},
				{-1690, 363, -7},
				{-2604, 222, -44},
			};
			for _, p in ipairs(points) do
				eq.spawn2(13118,0,0,p[1],p[2],p[3],0);
				eq.spawn2(13118,0,0,p[1] + 5,p[2],p[3],0);
			end
		end
	elseif(e.message:findi("brave fighter")) then
		-- made up: no era source has Dexlin's reply below amiable
		e.self:Say("The Gemchoppers do not know you well enough for me to trust you with their business.  Prove yourself a friend of Ak'Anon first.");
	end
end

function event_trade(e)
	local item_lib = require("items");

	if(item_lib.check_turn_in(e.trade, {item1 = 12376})) then
		e.self:Say("Good Work. Unfortunately, I must investigate other matters in the name of Ak'anon.  Here.  You deliver the tin box to Lord Jenork of the Gem Choppers.  He shall reward you. Be safe my friend.  I must go now. Farewell.");
		e.other:SummonItem(12378); -- Give Undead Brownie Bones for turnin to Narron Jenork (Ak'Anon)
		e.other:Ding();
		e.other:Faction(255,15,0); -- Gem Choppers
		e.other:Faction(288,15,0); -- Merchants of Ak'Anon
		e.other:Faction(333,15,0); -- King Ak'Anon
		e.other:Faction(238,-15,0); -- Dark Reflection
		e.other:AddEXP(10000);
		eq.depop_with_timer();
	end
	item_lib.return_items(e.self, e.other, e.trade)
end
