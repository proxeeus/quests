-- Vekis (firiona, npc 84239): Trooper Scale Breastplate step.
-- Sergeant Daelione spawns her on death. Daelione's Implant 14815 calls Commander Streaven to the bridge
-- at the outpost. The wiki gives her less than 10 minutes before she leaves.
-- Streaven's spot: x/y from the P2002 Vekis script; z read from maps/base/firiona.map (bridge deck at -82).

local streaven_id = 84412; -- Commander_Streaven (new, see audit/sql/overthere_trooper_scale_armor.sql)

function event_spawn(e)
	eq.set_timer("leave", 600000);
end

function event_timer(e)
	if e.timer == "leave" then
		eq.stop_timer("leave");
		eq.depop();
	end
end

function event_say(e)
	if e.message:findi("hail") then
		e.self:Emote("ignores you.");
	end
end

function event_trade(e)
	local item_lib = require("items");

	if eq.get_entity_list():IsMobSpawnedByNpcTypeID(streaven_id) then
		e.self:Emote("hisses. Streaven is already away from his guards.");
	elseif item_lib.check_turn_in(e.trade, {item1 = 14815}) then -- Daelione's Implant
		eq.spawn2(streaven_id, 0, 0, 2130, -2571, -78, 0);
		e.other:Ding();
		eq.depop();
		return;
	end
	item_lib.return_items(e.self, e.other, e.trade);
end
