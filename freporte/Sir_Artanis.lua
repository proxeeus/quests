function event_say(e)
	if(e.message:findi("befallen")) then
		e.self:Say("You did well to ride swiftly with this news. I must take this directly to Valeron Dushire. If you learn more about this plot that would unleash this monster upon Norrath or wish to someday soon aid the Knights of Truth in putting down this evil, then return to speak to me again at a later time.");
	end
end

function event_trade(e)
	local item_lib = require("items");

	if(item_lib.check_turn_in(e.trade, {item1 = 18474})) then
		e.self:Say("By Marr, what is this? .. Burning Dead .. .. Marnek! By my blade this must be stopped! Where did you find this?");
	end
	-- The Ghostly Bridle (31492) hand-in for the Bridle of Sir Ariam (31496, Summon Horse) is removed: a later
	-- horse quest whose spell the 2001 client doesn't have. Spell audit, 2026-12-20.
	item_lib.return_items(e.self, e.other, e.trade)
end
