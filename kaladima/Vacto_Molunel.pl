sub EVENT_SAY { 
if($text=~/Hail/i){
quest::say("Well met. $name!  I am Vacto Molunel.  If you are seeking to outfit yourself with the finest weapons in all of Kaladim. I am the one to see.  I also posses a [rare talent] you might find useful.");
}
if($text=~/rare talent/i){
quest::say("Piqued your interest. did I?  Well. you see. I am one of the few dwarves who possess the knowledge and talent to craft a unique type of armor entirely out of scarab carapaces.  While my specialty is making [scarab helms]. I have also been convinced to make [scarab breastplates] and [scarab boots] from time to time.  All of the pieces I craft are to dwarven proportions. but I have had some gnomish and halfling customers as well.  They come from all over for my armor.");
}
if($text=~/scarab helm/i){
quest::say("Interested in a scarab helm. are you?  Well. because my talent is so unique and my time is so valuable. I am afraid I could only make you a helm if you were to provide me with the two scarab carapaces necessary to accommodate a head such as yours.  I will also need a payment of 5 gold pieces.  The Butcherblocks are crawling with worker scarabs that have just the right size carapaces for our needs.");
}
if($text=~/scarab breastplate/i){
quest::say("Ah..  A  scarab breastplate.. hmm.  Well. if you want to convince me to go though the trouble of crafting one of those. not only will you have to pay my fee of 23 gold pieces. you must provide me with a pristine giant scarab carapace.  I refuse to make a breastplate with cracked carapaces."); 
}
if($text=~/boots/i){
quest::say("Ah..  Scarab Boots.. hmm.  Well. if you want to convince me to go though the trouble of crafting a pair of those. not only will you have to pay my fee of 17 gold pieces. you must provide me with a cracked giant scarab shell and 2 scarab legs."); 
}
 }

# Text, prices and faction limits from the wiki. It gives no amounts: faction 5 as Trantor Everhot, exp 1500 as Canloe Nusback for a belt.
sub EVENT_ITEM {
	my $paid = ($copper || 0) + 10 * ($silver || 0) + 100 * ($gold || 0) + 1000 * ($platinum || 0); # any mix of coins
	my $reward = 0;
	if($faction <= 5 && $paid >= 500 && plugin::check_handin(\%itemcount, 13849 => 2)) { # Scarab Carapace
		$reward = 2175; # Small Scarab Helm
		$paid -= 500;
		quest::say("Excellent. Here is your helm. Wear it with pride! And be sure to occasionally wipe out the insulating mucus that tends to build up on its underside. It will make your hair fall out. One more thing, would you be interested in [scarab boots] to match your helm?");
	}
	elsif($faction <= 4 && $paid >= 2300 && plugin::check_handin(\%itemcount, 13133 => 1)) { # Pristine Giant Scarab Carapace
		$reward = 2176; # Small Scarab Breastplate
		$paid -= 2300;
		quest::say("If I do say so myself, this is one of the finest breastplates in all of Norrath. I am truly a master at my craft. You might want to wipe out some of the excess scarab goo before wearing, though.");
	}
	elsif($faction <= 5 && $paid >= 1700 && plugin::check_handin(\%itemcount, 13132 => 1, 13848 => 2)) { # Cracked Giant Scarab Carapace, Scarab Legs
		$reward = 2177; # Small Scarab Boots
		$paid -= 1700;
		quest::say("Very good! Let me see here. Thread the legs around like this and... There ya go. Wear them with pride!");
	}
	plugin::return_items(\%itemcount); # before the reward: it gives nothing back right after one
	if($reward) {
		quest::summonitem($reward);
		quest::ding();
		quest::faction(312, 5);  # Storm Guard
		quest::faction(274, 5);  # Kazon Stormhammer
		quest::faction(293, 5);  # Miners Guild 249
		quest::faction(290, 5);  # Merchants of Kaladim
		quest::faction(232, -5); # Craknek Warriors
		quest::exp(1500);
	}
	if($paid > 0) { # the change, or everything after a wrong hand-in
		quest::givecash($paid % 10, int($paid / 10) % 10, int($paid / 100) % 10, int($paid / 1000));
	}
}
#END of FILE Zone:kaladima  ID:60004 -- Vacto_Molunel 

