sub EVENT_SAY { 
if($text=~/Hail/i){
quest::say("Hail. and welcome to Stormguard Hall. home to all great warriors! Are you also a [warrior of the Stormguard] or do you [follow another guild]?");
}
if($text=~/i am a warrior of the stormguard/i){
quest::say("As I thought. You do not appear to be one who relies on wits rather than brawn. no offense. I have word that a Stormguard on duty has deserted his post at one of the guardposts in the Butcherblocks. I want you to go and seek him out. He is Guard Bundin. Return his Stormguard axe to me. along with his head. There shall be no cowards in the Stormguard!!");
}
if($text=~/i follow another guild/i){
quest::say("Then go to your guild. This is the hall of the dwarven warriors - not a place for common folk to lounge around."); }
}

sub EVENT_ITEM {
	# Blyle Bundin's Head. Text, weapon and coin from the wiki ("a Bronze Weapon"), exp and faction amounts from P2002
	if(plugin::check_handin(\%itemcount, 12156 => 1, 5014 => 1)) {     # Dwarf Head, Rusty Axe
		quest::say("I shall display this in the guard hall. Let it be a warning to all those who dare to run from battle. As for you. That was splendid work, but next remember to wrap decapitated heads in something drip proof. Those stains will never come off!! Oh yes, and here is your reward.");
		plugin::return_items(\%itemcount);     # before the reward: it gives nothing back right after one
		quest::summonitem(quest::ChooseRandom(5026 .. 5037, 6019, 6021 .. 6025, 7012 .. 7016));     # bronze weapons
		quest::ding();
		quest::faction(312, 5);     # Storm Guard
		quest::faction(274, 5);     # Kazon Stormhammer
		quest::faction(293, 5);     # Miners Guild 249
		quest::faction(290, 5);     # Merchants of Kaladim
		quest::faction(232, -5);     # Craknek Warriors
		quest::exp(5000);
		quest::givecash(0, 0, 6, 0);
		return;
	}
	#do all other handins first with plugin, then let it do disciplines
	plugin::try_tome_handins(\%itemcount, $class, 'Warrior');
	plugin::return_items(\%itemcount);
}
#END of FILE Zone:kaladima  ID:60006 -- Hogunk_Ventille 
