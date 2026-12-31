#Pazin_Punox.pl
#Rogue Tome Handin/Rogue Master Sketch
#Honeybugger Assassin: the talk is from content/quests/docs/EverQuest.chm, the last line from the wiki. The wiki calls the reward
#only "garbage from other guild exploits", so the items and the amounts (Tani N`Mar's) are choices.

sub EVENT_SAY { 
	if($text=~/Hail/i){
		quest::say("Welcome to the Hall of the Ebon Mask. You had best be a rogue or you have no business here. We have nothing to say to outsiders. We deal only with [new recruits] and loyal members.");
	}
	if($text=~/new recruit/i){
		quest::say("I can see. You have the look of an inexperienced rogue. I do not see why we accept such scrubs. I have good mind to test your skills. Then again, I cannot see you being capable of harming that [honey man].");
	}
	elsif($text=~/honey man/i){
		quest::say("Actually it is a woman. In the Misty Thicket within the walls of the halflings, there is a honeycomb collector named Lil Honeybugger. She is the one who creates the special life giving Honey Jum for the halflings. The King has called upon us to contract an assassin to [teach Lil a lesson].");
	}
	elsif($text=~/teach lil a lesson/i){
		quest::say("I suppose you shall do. The King has commanded me to pay you a great reward upon completion. All you need to do is find your way to the Misty Thicket and into the halfling territory beyond the Great Wall. Then seek out Lil Honeybugger. She lives with her brother in a mound far from the other little people. Return her head to me and the King's reward is yours.");
	}
	if ($text=~/dark assassin/i) {
		quest::say("Aye we were visited by that dark assassin, he left some sketch in my safekeeping, I would gladly give you a copy if you would take care of a problem that has been vexing me.");
	}
	if ($text=~/vexing you/i) {
		quest::say("An old student of mine who goes by the name Lon has disgraced this House; his betrayal to Innoruuk and Neriak is unforgivable.");
		quest::emote("grins 'He must be punished through deceit and trickery. Make him your friend, do as he asks, and pretend to be Redeemed as he calls it. Once you are Redeemed take the cursed blade of Ro and run it through his heart. Bring me his rapier and his head and I shall know the task is complete.'");
	}
}
sub EVENT_ITEM {
	if($faction <= 4 && plugin::check_handin(\%itemcount, 13890 => 1)){#Lil Honeybugger's Head, amiable or better
		quest::say("Foolish young elf. This was no contract from King Naythox. I wanted Lil Honeybugger killed before she gave birth to my child. Only a naive dark elf would set foot in Halfling territory. Here's your great reward, garbage from other guild exploits.");
		quest::summonitem(13071);#Rat Whiskers
		quest::summonitem(7007);#Rusty Dagger
		quest::exp(5000);
		quest::faction(5008,5); #Hall of the Ebon Mask
		quest::faction(262,-5); #Guards of Qeynos
		quest::faction(320,-5); #Wolves of the North
		quest::faction(263,-5); #Guardians of the Vale
		quest::faction(329,-5); #Carson McCabe
	}
	if(plugin::check_handin(\%itemcount, 7041 => 1, 9438 => 1)){#Burning Rapier, Lon's Head
		quest::emote("laughs. 'Here, take this then!'");#text made up
		quest::summonitem(24095);#Vein Rot Sketch
	}
 	#do all other handins first with plugin, then let it do disciplines
  	#Preserved from original file
  	plugin::try_tome_handins(\%itemcount, $class, 'Rogue');
  	plugin::return_items(\%itemcount);
}#END of FILE Zone:neriakc  ID:42075 -- Pazin_Punox 
