function event_spawn(e)
	eq.set_timer("depop",300000);
	e.self:Say("Hail, I have come to assist.");
end

function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Huddo, " .. e.other:GetName() .. ", me Ooga. Me make gud medaceen. Me can make tes' for yuz. Me got tes' of shrink, me got tes' of snake. Mmmm, me tink me got anudder.. Oh ya, me also got da tes' of witch doktor. Me do trade stuff fo udders too. ");
	elseif(e.message:findi("shrink")) then 			--shaman test of shrink
		e.self:Say("Ohh! Dat gud tes', me know cuz me did it. Me had get a Efreeti War Club, Djinni Statuette, sum Corrosive Venom an' sum Wooden Bands. Was hard for Ooga, me took long to get dem. Yuz give all to me at sam time me give yuz what me got.");
	elseif(e.message:findi("snake")) then 			--shaman test of the snake
		e.self:Say("Mmm, tes' of snake not too bad, me did It an still alive. When me did It, me got Emerald Spiroc Feather, Bixie Essence, an' Spiritualists Ring. Me get gud stuff for dat. Yuz giv me stuff all at once an me give to yuz what me got.");
	elseif(e.message:findi("witch")) then 			--shaman test of the witch doctor; he spells it "witch doktor"
		e.self:Say("Oh! Now yuz got In da big mojo, me had big hard time wit dis one. Me got In lot of trouble when me got Efreeti War Maul, Thickened Nectar, Fire Sky Ruby an' Symbol Of Veeshan. Yuz giv to me, Me be easy on yuz an' giv prize me got.");
	elseif(e.message:findi("trade")) then
		e.self:Say("Me wunt Crimson Ring of Desinence. Me gib gud stuffs baks!");
	end
end

function event_trade(e)
	local item_lib = require("items");
	if(item_lib.check_turn_in(e.trade, {item1 = 20845, item2 = 20955, item3 = 20842, item4 = 20841})) then 		--shaman test of shrink using efreeti war club, djinni statuette, corrosive venom, wooden bands
		e.other:SummonItem(27729); --warhammer of the wind
		e.other:AddEXP(100000);
		e.self:Say("Take dis.");
		e.other:Ding();
		eq.depop();

	elseif(item_lib.check_turn_in(e.trade, {item1 = 20962, item2 = 20843, item3 = 20844})) then 	--shaman test of the snake using emerald spiroc feather, bixie essence, spiritualist's ring
		e.other:SummonItem(27730); --vermilion sky ring
		e.other:AddEXP(100000);
		e.self:Say("Take dis.");
		e.other:Ding();
		eq.depop();

	elseif(item_lib.check_turn_in(e.trade, {item1 = 20846, item2 = 20969, item3 = 20848, item4 = 20847})) then 	--shaman test of the witch doctor using efreeti war maul, thickened nectar, fire sky ruby, symbol of veeshan
		e.other:SummonItem(11694); --garduk
		e.other:AddEXP(100000);
		e.self:Say("Take dis.");
		e.other:Ding();
		eq.depop();

	elseif(item_lib.check_turn_in(e.trade, {item1 = 11695})) then --trade: crimson ring of desinence
		e.other:SummonItem(27730); --vermilion sky ring
		e.self:Say("Take dis.");
		e.other:Ding();
	end
	item_lib.return_items(e.self, e.other, e.trade)
end

function event_timer(e)
	eq.stop_timer("depop");
	eq.depop();
end

-------------------------------------------------------------------------------------------------
-- Converted to .lua using MATLAB converter written by Stryd
-- Find/replace data for .pl --> .lua conversions provided by Speedz, Stryd, Sorvani and Robregen
-------------------------------------------------------------------------------------------------
