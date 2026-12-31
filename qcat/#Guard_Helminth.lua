---- Quest: Qeynos Badge of Honor (Badge #4)

local proven; -- he has seen the seal

function event_spawn(e)
	proven = false;
	eq.set_timer("depop",20 * 60 * 1000);
end

function event_timer(e)
	if(e.timer == "depop") then
		eq.depop();
	end
end

function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Who are you and what are you doing here? This place is not safe. You are to leave here immediately! You do not belong here!");
	elseif(e.message:findi("dead")) then
		e.self:Say("So he did not make it, that is a shame. I managed to defeat all of the enemies. It was difficult but they were no match for one of my skill. Did [Vegalys send you]?");
	elseif(e.message:findi("vegalys")) then
		e.self:Say("So Vegalys sent you to check on our progress then? I don't believe you. Prove it!");
	elseif(proven and e.message:findi("ready")) then
		local corrupt = eq.unique_spawn(45207,0,0,-49,379,-38,256); -- #Corrupt_Guard_Helminth
		local necromancer = eq.unique_spawn(45209,0,0,-48,415,-38,254); -- #a_necromancer
		corrupt:AddToHateList(e.other,1);
		necromancer:AddToHateList(e.other,1);
		eq.depop();
	end
end

function event_trade(e)
	local item_lib = require("items");

	if(item_lib.check_turn_in(e.trade, {item1 = 2694})) then -- Seal of Vegalys
		proven = true;
		e.self:Say("Well, well! Vegalys did send you after all. Are you [ready to complete the mission]? I am certain I know where Azibelle is hiding.");
		e.other:SummonItem(2694); -- Seal of Vegalys
	end
	item_lib.return_items(e.self, e.other, e.trade)
end
