---- Quest: Researcher's Badge (Badge #3), a rat released on an empty tile
-- Its aura runs along the row and the column in four directions. The first healthy rat it meets sends it back, and the diseased rats in
-- between are cured. Without a healthy rat in that direction nothing happens. A released rat counts as healthy for the next aura.

local DISEASED = 2179;
local HEALTHY = 2180;
local ENCHANTED = 2181;

local DIRECTIONS = {{1,0}, {-1,0}, {0,1}, {0,-1}};

function event_spawn(e)
	e.self:Emote("scurries happily out of the jar.");

	local my_x, my_y = e.self:GetX(), e.self:GetY();
	local rats = {};
	local npc_list = eq.get_entity_list():GetNPCList();
	for npc in npc_list.entries do
		local id = npc:GetNPCTypeID();
		if((id == DISEASED or id == HEALTHY or id == ENCHANTED) and npc:GetID() ~= e.self:GetID()) then
			rats[#rats + 1] = {npc = npc, healthy = (id ~= DISEASED), dx = npc:GetX() - my_x, dy = npc:GetY() - my_y};
		end
	end

	for _, direction in ipairs(DIRECTIONS) do
		local line, nearest = {}, nil;
		for _, rat in ipairs(rats) do
			local along = rat.dx * direction[1] + rat.dy * direction[2];
			local aside = math.abs(rat.dx * direction[2]) + math.abs(rat.dy * direction[1]);
			if(along > 1 and aside < 1) then -- in this row or column, on this side
				if(not rat.healthy) then
					line[#line + 1] = {npc = rat.npc, along = along};
				elseif(nearest == nil or along < nearest) then
					nearest = along;
				end
			end
		end
		for _, rat in ipairs(line) do
			if(nearest ~= nil and rat.along < nearest) then
				eq.spawn2(HEALTHY,0,0,rat.npc:GetX(),rat.npc:GetY(),rat.npc:GetZ(),0);
				rat.npc:Depop();
			end
		end
	end
end
