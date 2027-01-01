function event_say(e)
  if(e.message:findi("hail")) then
    e.self:Say("Hello, have you seen my daughter?");
  elseif(e.message:findi("daughter")) then
    e.self:Say("Yes, my daughter. She went to play near the aqueducts with her doll and now she is gone. If only there was some sign of her..");
  end
end

function event_trade(e)
  local item_lib =require("items");
  if(item_lib.check_turn_in(e.trade, {item1 = 13712})) then
    e.self:Emote("tries to keep her composure. She hands you a velvet choker with great effort, and then bursts into tears.");
    e.other:SummonItem(1316);
    e.other:Ding();
    e.other:Faction(262,2,0); -- Guards of Qeynos
    e.other:Faction(219,1,0); -- Antonius Bayle
    e.other:Faction(230,-1,0); -- Corrupt Qeynos Guards
    e.other:Faction(223,-1,0); -- CIrcle of Unseen Hands
    e.other:Faction(291,1,0); -- Merchants of Qeynos
    e.other:AddEXP(27440);
    e.other:GiveCash(0,5,0,0); -- the wiki says coin, without an amount
  end
  item_lib.return_items(e.self, e.other, e.trade)
end

function event_combat(e)
	if(e.joined) then
		e.self:Say("Guards!!  Guards!!");
	end
end

function event_death_complete(e)
	e.self:Say("My comrades will avenge my death.");
end
