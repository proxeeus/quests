---- Quest: Interrogator's Badge (Badge #2)
-- The interrogator (14050) spawns him at the hermit's house and they talk by signals. One blow at any time makes him give in. From then on
-- he can't be hurt, he signs the document and he leads the way to the druid ring on "take us to the location".

local INTERROGATOR = 14050;
local NO_HARM = 35; -- special ability: players, bots and pets can't attack him

local yielded; -- he has been hit and gives in
local leading; -- he is on his way to the druid ring
local arrived; -- the interrogator has reached the druid ring
local signed; -- his confession is signed

function event_spawn(e)
	yielded = false;
	leading = false;
	arrived = false;
	signed = false;
	eq.signal(INTERROGATOR,1,5000);
end

function event_say(e)
	if(e.message:findi("location") and yielded and not leading) then
		leading = true;
		e.self:Say("Fine, follow me creeps.");
		eq.move_to(-3098,-5872,94,160,true);
		eq.signal(INTERROGATOR,7,1);
	end
end

function event_signal(e)
	if(e.signal == 7) then
		arrived = true;
		if(signed) then
			leave(e);
		else
			e.self:Say("There... They are hiding out just down the hill here... Now release me!");
			eq.signal(INTERROGATOR,8,5000);
		end
	elseif(yielded) then
		return; -- the rest is the talk before the first blow
	elseif(e.signal == 1) then
		e.self:Say("I think you've been breathing the air in the Northern Plains of Karana for too long. I will most certainly not tell you anything about their whereabouts, much less lead you right to them. You are not right in the head.");
		eq.move_to(-2750,-5465,0,192,true);
		eq.signal(INTERROGATOR,2,5000);
	elseif(e.signal == 2) then
		e.self:Say("What a joke! I'm not telling you a thing. You don't look like you could scare a moss snake. I'm not afraid of you!");
		eq.signal(INTERROGATOR,3,5000);
	elseif(e.signal == 3) then
		e.self:Emote("reels back, his eyes wide with shock. 'Ow,' he says nervously.");
		e.self:DoAnim(14);
		eq.signal(INTERROGATOR,4,5000);
	elseif(e.signal == 4) then
		e.self:Emote("winces and says, 'Oh. Yeah right. Like I'm afraid of that moron or something.' Theodore glances nervously over at you.");
		eq.signal(INTERROGATOR,5,5000);
	elseif(e.signal == 5) then
		e.self:Emote("gulps nervously.");
	end
end

function event_combat(e)
	if(e.joined == true and not yielded) then
		yielded = true;
		e.self:SetSpecialAbility(NO_HARM,1);
		eq.set_timer("defeat",500);
	end
end

function event_timer(e)
	if(e.timer == "defeat") then
		eq.stop_timer("defeat");
		e.self:WipeHateList();
		e.self:Say("Sweet father of rot, alright already! Stop hitting me and tell me what you want me to do!");
		eq.signal(INTERROGATOR,6,5000);
	end
end

function event_trade(e)
	local item_lib = require("items");

	if(yielded and not signed and item_lib.check_turn_in(e.trade, {item1 = 2344})) then -- Confession Document
		signed = true;
		e.self:Emote("makes a big X at the bottom of the document and hands it back saying, 'A bunch of worthless thugs is all you folks are!'");
		e.other:SummonItem(2395); -- Theodore's Confession
		e.other:Ding();
		e.other:AddEXP(1000);
		if(arrived) then
			leave(e);
		end
	end
	item_lib.return_items(e.self, e.other, e.trade)
end

function leave(e)
	e.self:Say("Whoa! It's up to you guys from here. I'm out of here!");
	eq.signal(INTERROGATOR,9,5000);
	eq.depop();
end
