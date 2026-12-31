-- Sentry Xyrin Quest. Styria_Fearnon.pl spawns her when a player asks about her. The potion starts her stand: she runs up to
-- the spectres (grid 88), and after six minutes she leaves the harpoon wherever she is.
local shouted = false;

function event_spawn(e)
	shouted = false;
	eq.set_timer("depop",3600000);
	-- eq.set_anim(69132,1);
end

function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Shhhh!! Keep quiet! Can you not tell this island is inhabited by undead? I wish to take the fight to them, but I am weak from the [boat disaster].");
	elseif(e.message:findi("boat disaster")) then
		e.self:Say("I was returning to my temple in Freeport in a small boat when the storm hit. I soon found myself shipwrecked on this evil island of undead. The words of Marr tell me to destroy these beings, but I am far too weak. If I only had a sip of the [Potion of Marr].");
	elseif(e.message:findi("potion of marr")) then
		e.self:Say("The Potion of Marr was created for the Sentries of Passion. It makes us alert and energetic. It will work only on sentries such as myself. It is distributed by Serna Tasknon of the Temple of Marr in Freeport.");
	end
end

function event_trade(e)
	local item_lib = require("items");

	if(item_lib.check_turn_in(e.trade, {item1 = 12134})) then
		e.self:Say("Ahhhh! I am energized! Come! Let us show these undead the greatness of Erollisi Marr!");
		e.other:SummonItem(12135);
		e.other:Ding();
		e.other:Faction(362,5,0);
		e.other:Faction(330,-10,0);
		e.other:Faction(281,5,0);
		e.other:AddEXP(100);
		if(not eq.has_timer("leave")) then -- a second potion doesn't start the stand again
			eq.stop_timer("depop");
			eq.set_timer("leave",360000);
			e.self:SetRunning(true);
			eq.start(88);
		end
	end
	item_lib.return_items(e.self, e.other, e.trade)
end

function event_combat(e)
	if(e.joined and eq.has_timer("leave")) then
		e.self:Say("Let the fury of passion smite thee!");
	end
end

function event_waypoint_arrive(e)
	if(e.wp == 2 and not shouted) then -- the top of the island
		shouted = true;
		e.self:Shout("Long live Marr !!");
	end
end

function event_timer(e)
	if(e.timer == "leave") then
		e.self:Say("Many thanks to all who aided in this battle. I offer you this, a weapon I found on a slain Erudite paladin. May Marr watch over his soul and may Marr guide yours. Now I must go.");
		eq.create_ground_object(5414,e.self:GetX(),e.self:GetY(),e.self:GetZ(),0,1800000); -- deepwater harpoon
	end
	eq.stop_timer(e.timer);
	eq.depop_with_timer(); -- keeps the respawn if a spawn point placed her
end
