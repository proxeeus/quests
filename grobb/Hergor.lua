function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Whats you wants!!  Me great master of da bashers.  Me tinks yooz must be lookin' fer trainin'.  Yooz looks like a weaklin'.  Me train yooz and yooz helps me get fatter.  Well!!  Are yooz gonna [helps Hergor get fatter]?!!");
	elseif(e.message:findi("helps hergor get fatter")) then
		e.self:Say("Yooz makes da good choice.  Me nevers get enuff ta eats.  Eats more and gets more stronger. me always say.  Yooz gos and speaks wit carver Cagrek.  Yooz tell him [Hergor wants his fungus dung pie].  Yooz duz dis and me gives you sum rawhide armer or tatters armer.");
	end
end

function event_trade(e)
	local item_lib = require("items");
	if(item_lib.check_turn_in(e.trade, {item1 = 12210})) then -- Fungus Dung Pie
		e.self:Say("Mmmmm..Mm..Mmm!!! Dat smells gud!! Me gets more fat and get more strength. You dus gud job weekiling. Me gives you dis armer. Now gos away. Me no share pie wit weekling.");
		e.other:SummonItem(eq.ChooseRandom(2125,2126,2127,2129,2131,2133,2134,2161,2162,2163,2164,2165,2166,2167,2168,2169,2170,2171,2172)); -- Random Large Tattered or Large Raw-hide armor
		e.other:Ding();
		e.other:Faction(235,10,0); -- Da Bashers
		e.other:Faction(222,-10,0); -- Broken Skull Clan
		e.other:AddEXP(100);
		e.other:GiveCash(0,0,2,0);
	end
	item_lib.return_items(e.self, e.other, e.trade)
end

-- END of FILE Zone:grobb  ID:2548 -- Hergor