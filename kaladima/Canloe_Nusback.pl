sub EVENT_SAY { 
if($text=~/Hail/i){
quest::say("Step forward and speak up. young $name! Kaladim can always use another warrior. Are you [ready to serve Kaladim] or has a yellow streak appeared down your back?");
}
if($text=~/i am ready to serve kaladim/i){
quest::say("Then serve you shall. Let your training begin on the battlefields of Faydwer. Seek out and destroy all [Crushbone orcs]. Return their belts to me.  I shall also reward you for every two orc legionnaire shoulder pads returned.  A warrior great enough to slay one legionnaire shall surely have no problem with another.  Go. and let the cleansing of Faydwer begin.");
}
if($text=~/what crushbone orcs/i){
quest::say("The army of the Crushbone orcs is deadly indeed. They are great military strategists. It was a legion of them that brought down the great [Trondle Ogrebane]. Speak with Furtog Ogrebane about the Crushbones. He has need of warriors such as you.");
}
if($text=~/who is crushbone orcs/i){
quest::say("The army of the Crushbone orcs is deadly indeed. They are great military strategists. It was a legion of them that brought down the great [Trondle Ogrebane]. Speak with Furtog Ogrebane about the Crushbones. He has need of warriors such as you.");
}
if($text=~/who is trondle ogrebane/i){
quest::say("Trondle Ogrebane is the legendary dwarven warrior who single-handedly exterminated the ogre clan called the [Mudtoes]. He was recently killed in battle. It took an entire legion of Crushbone orcs to bring him down. Furtog is still fuming about that.");
}
if($text=~/what mudtoes/i){
quest::say("The Mudtoes were a small clan of ogres. They lived somewhere in the Butcherblock Mountains. They had an insatiable appetite for dwarves. They were finally destroyed by the hand of Trondle Ogrebane.");
}
}


# A reward for each Crushbone Belt and for every two Crushbone Shoulderpads, whatever else is in the trade.
# Items and coin from the wiki, faction amounts from P2002. Exp from what players measured on the wiki: a belt is worth about 4400
# (4% of level 7, 2% of level 9, 1.3% of level 11) and two pads as much as four belts. This zone pays 66.5% of the numbers below
# (exp rule 0.5, zone 1.33), so 6600 gives 4389.
sub EVENT_ITEM {
	my $belts = int($itemcount{13318} || 0);     # Crushbone Belt
	my $pairs = int(($itemcount{13319} || 0) / 2);     # Crushbone Shoulderpads
	$itemcount{13318} -= $belts if($belts);
	$itemcount{13319} -= 2 * $pairs if($pairs);
	my $mixed = 0;     # one Crushbone pad and one Deathfist pad, from before
	if($itemcount{13319} && $itemcount{13917}) {
		$mixed = 1;
		$itemcount{13319}--;
		$itemcount{13917}--;
	}
	if($itemcount{13319}) {
		quest::say("Yes, yes!! You have slain one legionnaire, but I reward for proof of two. Certainly you do not find another battle with the legionnaires difficult!!");
	}
	if($belts || $pairs || $mixed) {
		plugin::return_items(\%itemcount);     # before the reward: it gives nothing back right after one
		quest::ding();
	}
	if($belts || $pairs) {
		quest::say("Good work, warrior! Now continue with your training. Only on the battlefield can one become a great warrior.");
	}
	for (1 .. $belts) {
		quest::summonitem(quest::ChooseRandom(2113 .. 2124));     # small tattered and patchwork armor
		quest::exp(6600);
		quest::faction(312, 10);     # Storm Guard
		quest::faction(274, 1);     # Kazon Stormhammer
		quest::faction(293, 1);     # Miners Guild 249
		quest::faction(290, 2);     # Merchants of Kaladim
		quest::faction(232, -2);     # Craknek Warriors
		quest::givecash(int(rand(10)), int(rand(10)), 1, 0);
	}
	for (1 .. $pairs) {
		quest::summonitem(quest::ChooseRandom(10017, 10018, 5024, 6014, 2116, 2119, 2120, 2124));     # Turquoise, Hematite, rusty weapons, small armor
		quest::exp(26400);
		canloe_pad_faction();
		quest::givecash(5, 0, 3, 0);
	}
	if($mixed) {
		quest::say("Aha!! You have downed a Crushbone legionnaire!! You have shown yourself to be a strong warrior. Take this. This is more becoming of a great warrior such as yourself. Let no creature stand in the way of the Stormguard!");
		quest::summonitem(10017);     # Turquoise
		quest::exp(1600);
		canloe_pad_faction();
		quest::givecash(0, 0, 1, 0);
	}
	return if($belts || $pairs || $mixed);
	#do all other handins first with plugin, then let it do disciplines
	plugin::try_tome_handins(\%itemcount, $class, 'Warrior');
	plugin::return_items(\%itemcount);
}

sub canloe_pad_faction {
	quest::faction(312, 15);     # Storm Guard
	quest::faction(274, 2);     # Kazon Stormhammer
	quest::faction(293, 2);     # Miners Guild 249
	quest::faction(290, 3);     # Merchants of Kaladim
	quest::faction(232, -3);     # Craknek Warriors
}
#END of FILE Zone:kaladima  ID:60005 -- Canloe_Nusback 
