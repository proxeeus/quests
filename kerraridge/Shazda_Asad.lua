function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Rrrr..I am Asad, Shazda of the Kerran [Sejah]. It is my duty to ensure the safety of what lands have not been taken from us by the Erudites, and to train my soldiers in the fighting styles of our heritage.");
	elseif(e.message:findi("sejah")) then
		e.self:Say("The soldiers of our sejah are all trained from the time they are weaned from their matriarchs. If you wish to be honored by the sejah you must prove to us your loyalty and devotion to the defense of our lands. In Toxxulia Forest there are Erudite emissaries who constantly attempt to encroach upon our territory. Bring me the head of one such emissary.");
	end
end

function event_trade(e)
	local item_lib = require("items");

	-- both tests need indifferent or better
	if(e.other:GetFaction(e.self) <= 5) then
		if(item_lib.check_turn_in(e.trade, {item1 = 12319})) then -- Emissary Head
			e.self:Say("Excellent work, young ayyar! You have proven your willingness to dispose of the enemies of our tribe, now you must face one of their most murderous sentries! Bring me the head of Sentinel Creot and I shall induct you into our sejah!");
			e.other:SummonItem(10343,5); -- Kejaar Totem
			e.other:Ding();
			e.other:Faction(382,15,0); -- Kerra Isle
			e.other:AddEXP(5000);
		elseif(item_lib.check_turn_in(e.trade, {item1 = 12438})) then -- Sentinel Creot's Head
			e.self:Say("You have proven your self yet again! You are now a full member of our sejah because of this brave act! To show your status here is a bracer for you to wear.");
			e.other:SummonItem(3147); -- Sejah Ghulam Bracer
			e.other:Ding();
			e.other:Faction(382,15,0); -- Kerra Isle
			e.other:AddEXP(6500);
		end
	end
	item_lib.return_items(e.self, e.other, e.trade)
end

function event_combat(e)
	if e.joined then
		e.self:Say("Rrrrrowwrrrr!!  For the great spirit of our ancestor, Kejaan, I shall rid our lands of your vile presence!");
	end
end
