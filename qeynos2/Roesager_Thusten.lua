function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Hail. " .. e.other:GetName() .. "!  My name is Roesager Thusten. Paladin of Life.  I am a loyal servant of the Prime Healer and I seek to destroy all who wish to bring death and disease to the land of Norrath.");
	elseif(e.message:findi("niclaus") and e.other:GetFaction(e.self) < 6) then -- indifferent or better
		e.self:Say("Niclaus Ressinn? Have you seen him? He is one of our paladins who was sent out to investigate the undead sightings in Qeynos Hills. I have a message from Jahnda for him, but I must continue my own search here in Qeynos. Could you take this to Niclaus? Your help would be appreciated.");
		e.other:SummonItem(18970); -- Note to Niclaus
	elseif(e.message:findi("proof")) then
		e.self:Say("Someone reported seeing a Plaguebringer roaming about in the hills near Qeynos. We have long suspected that their dark influence was spreading. I am searching for proof that they are now here in Qeynos. If you find anything, please bring it to me at the Temple of Life.");
	elseif(e.message:findi("bertoxxulous")) then
		e.self:Say("Bertoxxulous is a vile creature who rules the Plane of Disease. His filthy followers are spreading their stain across all of Norrath. We fear they are already here in Qeynos.");
	elseif(e.message:findi("disease") or e.message:findi("plaguebringer")) then
		e.self:Say("The Plaguebringers are followers of the disease lord, [Bertoxxulous]. We believe a sect of them now operates in Qeynos, but we need [proof] before we can act.");
	end
end

function event_trade(e)
	local item_lib = require("items");

	if(item_lib.check_turn_in(e.trade, {item1 = 18802})) then -- A Letter To Opal
		e.self:Say("Rodcet be praised!! This is what we have been searching for! On behalf of the Temple of Life, let me thank you and offer you this small reward for your aid in our war against the Plaguebringer.");
		e.other:SummonItem(14007); -- Potion of Light Healing
		e.other:Ding();
		e.other:Faction(341,10,0); -- Priests of Life
		e.other:Faction(280,10,0); -- Knights of Thunder
		e.other:Faction(262,10,0); -- Guards of Qeynos
		e.other:Faction(221,-20,0); -- Bloodsabers
		e.other:Faction(219,10,0); -- Antonius Bayle
		e.other:AddEXP(8000);
		e.other:GiveCash(0,3,0,0);
	end
	item_lib.return_items(e.self, e.other, e.trade)
end

-- END of FILE Zone:qeynos2  ID:2049 -- Roesager_Thusten