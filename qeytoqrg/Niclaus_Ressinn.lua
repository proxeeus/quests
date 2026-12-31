function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say(string.format("Hail. %s.  I am Niclaus Ressinn, loyal Paladin of Life. I am scouting the Qeynos Hills on orders from High Priestess Jahnda.  We have received reports of undead prowling these hills of late.",e.other:GetName()));
	end
end

function event_trade(e)
	local item_lib = require("items");

	if(item_lib.check_turn_in(e.trade, {item1 = 18970})) then -- Note to Niclaus
		e.self:Say("Oh, things are becoming dire here in Norrath. May Rodcet protect us! I have gathered most of the evidence I will need to present to Jahnda, but I could still use your assistance with one final piece. I need to recover a rib bone from one of the undead beasts that wander these hills. Be sure the rib bone comes from one of the putrid skeletons. They are the spawn of Bertoxxulous.");
		e.other:Faction(341,5,0); -- Priests of Life
		e.other:Faction(280,1,0); -- Knights of Thunder
		e.other:Faction(262,2,0); -- Guards of Qeynos
		e.other:Faction(221,-1,0); -- Bloodsabers
		e.other:Faction(219,1,0); -- Antonius Bayle
		e.other:GiveCash(4,0,0,0);
	elseif(item_lib.check_turn_in(e.trade, {item1 = 13722})) then -- Putrid Rib Bone
		e.self:Say("Excellent! Rodcet smiles upon us this day! Here, please take this pouch of evidence to Jahnda in the Temple of Life. She will know what we must do. I will remain here to keep an eye out for the minions of Bertoxxulous. Also, accept this small reward as a token of my appreciation of your efforts to rid Norrath of the influence of the Plaguebringer.");
		e.other:SummonItem(13720); -- Pouch of Evidence
		e.other:Ding();
		e.other:Faction(341,50,0); -- Priests of Life
		e.other:Faction(280,15,0); -- Knights of Thunder
		e.other:Faction(262,25,0); -- Guards of Qeynos
		e.other:Faction(221,-12,0); -- Bloodsabers
		e.other:Faction(219,7,0); -- Antonius Bayle
		e.other:AddEXP(16371);
		e.other:GiveCash(6,2,1,0);
	end
	item_lib.return_items(e.self, e.other, e.trade)
end

function event_waypoint_arrive(e)
	if(e.wp == 4 or e.wp == 8) then
		e.self:DoAnim(62);
	elseif(e.wp == 5) then
		e.self:SetRunning(true);
	elseif(e.wp == 6) then
		e.self:DoAnim(29);
	elseif(e.wp == 7) then
		e.self:Say("Guard! Come quick! The undead gather near the ruins of Geupal!");
		e.self:SetRunning(false);
	elseif(e.wp == 9) then
		e.self:DoAnim(7);
	elseif(e.wp == 10) then
		e.self:Say("Shh.. The fiends seems to dwell amongst the ruins. They wander off but eventually congregate back here. Shh.. OK NOW! RODCET PROTECT US!");
		e.self:SetRunning(true);
	elseif(e.wp == 11) then
		e.self:SetRunning(false);
	end
end

function event_combat(e)
	if(e.joined) then
		e.self:Say("Guards!!  Guards!!");
	end
end

function event_death_complete(e)
	e.self:Say("My comrades will avenge my death.");
end