---- Quest: Researcher's Badge (Badge #3), the rat test
-- Velarte (2052) spawns this when he gets the Research Briefing. It lays out one of five squares of sixteen tiles, 10 units apart, and gives
-- the player 18 minutes (6 hours of Norrath). Its entity variable "jars" counts the jars used in the right order.
-- O = healthy rat, X = diseased rat, _ = empty tile. All five can be solved with three jars.

local VELARTE = 2052;
local TILE = 2177;
local DISEASED = 2179;
local HEALTHY = 2180;
local ENCHANTED = 2181;

local LAYOUTS = {
	{"OX_O", "X_XO", "XX__", "_O__"},
	{"_XXO", "X_OX", "XX_X", "OXX_"},
	{"OX__", "X_XO", "XXX_", "_OO_"},
	{"OXX_", "_XXX", "X_O_", "_XXO"},
	{"_XXO", "_XXX", "X__X", "OXX_"}
};

local function clear_test()
	eq.depop_all(TILE);
	eq.depop_all(DISEASED);
	eq.depop_all(HEALTHY);
	eq.depop_all(ENCHANTED);
	eq.depop();
end

function event_spawn(e)
	local layout = LAYOUTS[math.random(#LAYOUTS)];
	e.self:SetEntityVariable("jars","0");
	for row = 1, 4 do
		for column = 1, 4 do
			local x = -282 + column * 10;
			local y = -172 - row * 10;
			local what = layout[row]:sub(column,column);
			if(what == "O") then
				eq.spawn2(HEALTHY,0,0,x,y,1,0);
			elseif(what == "X") then
				eq.spawn2(DISEASED,0,0,x,y,1,0);
			else
				eq.spawn2(TILE,0,0,x,y,3,0);
			end
		end
	end
	eq.set_timer("game_over",18 * 60 * 1000);
end

function event_timer(e)
	if(e.timer == "game_over") then
		eq.signal(VELARTE,2);
		clear_test();
	end
end

function event_signal(e)
	if(e.signal == 1) then -- solved
		clear_test();
	elseif(e.signal == 2) then -- a jar used out of order
		eq.signal(VELARTE,2);
		clear_test();
	end
end
