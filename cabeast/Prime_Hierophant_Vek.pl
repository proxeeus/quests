sub EVENT_SPAWN {
  $x = $npc->GetX();
  $y = $npc->GetY();
  quest::set_proximity($x - 50, $x + 50, $y - 50, $y + 50);
}

sub EVENT_ENTER {
  if(plugin::check_hasitem($client, 18206)) { 
		$client->Message(15,"As your reptilian eyes adjust to the darkness of the room, an imposing Iksar turns towards you, addressing you with a sharp hiss. 'I am Prime Hierophant Vek. The time has come young one. You have chosen the path of the Shaman. Open your inventory and read the note within. Once you are ready to begin your training, hand the note to me and we will continue.'");
  }
}

sub EVENT_SAY { 
	if($text=~/hail/i){
		quest::say("Praise to the ancients, my friend! There is much suffering to be given unto the world. I am the Prime Hierophant of the Temple of Terror.  Through me and my fellow priests flows the wisdom of our ancestors.");
	}
	if($text=~/trades/i){
		quest::say("I thought you might be one who was interested in the various different trades, but which one would suit you? Ahh, alas, it would be better to let you decide for yourself, perhaps you would even like to master them all! That would be quite a feat. Well, lets not get ahead of ourselves, here, take this book. When you have finished reading it, ask me for the [second book], and I shall give it to you. Inside them you will find the most basic recipes for each trade. These recipes are typically used as a base for more advanced crafting, for instance, if you wished to be a smith, one would need to find some ore and smelt it into something usable. Good luck!");
		quest::summonitem(51121);
	}
	if($text=~/second book/i){
		quest::say("Here is the second volume of the book you requested, may it serve you well!");
		quest::summonitem(51122);
	}
	if($text=~/unique weapon/i){
		quest::say("This goblin is known as a pit fighter. Though they are small, weak, and unintelligent, they still maintain a level of ferocity that surpasses that of most wild animals. This, along with a disgusting and perverse imagination, has allowed these pit fighters to reach heights of physical power most Iksar never see. This particular fighter uses his tongue liberally while fighting. He has ingested many deadly contagions and licked things from the slimy surfaces of the darkest and dankest crevasses imaginable. His tongue will do well to further our cause in pain and suffering.");
	}
	if($text=~/special potion/i){
		quest::say("It is a most lecherous distillment and has been the savior of many. Making it is a complicated procedure and collecting the ingredients is a task not for the average scholar. First one must melt the rare [gray ice] in a pot and boil 2 [pondfish spines] until the poison is extracted. Then take the extraction along with a portion of Hopeless Willow Moss and brew this with plain water in a common bottle. After you have the potion force one of our froglok workers to drink it. As it suffers and its life melts into a puddle you must quickly collect the remains. Bring back the ultimate product of that suffering, along with 2 fire emeralds and you will know sacrifice.");
	}
	if($text=~/gray ice/i){
		quest::say("Gray ice is a very rare element found only atop the highest peaks in the region known as Frontier Mountains. It is valued for its very caustic nature and is used in many ways by our alchemists.");
	}
	if($text=~/pondfish spines/i){
		quest::say("There is a small spring that is the father of two streams. One leads to the ocean while the other is a tributary to the great Lake of Ill Omen. Due to the mineral-rich waters of the spring, many fish in the area have developed poison-based defenses. Some of the larger fish are adorned with spines that carry a deadly poison. These are the spines you must gather.");
	}
}

sub EVENT_ITEM {
	if(plugin::check_handin(\%itemcount, 18206 => 1)){ #guild summon
		quest::say("Welcome, young petitioner. You have been summoned to this temple to join with the Scaled Mystics. Ours is the way of pain and suffering. Here is the weapon of a petitioner. Through you the power of our ancestors shall flow. As your wisdom grows, so shall your power. Someday you may be a vessel for the supreme might of the ancients. Seek knowldege with Oxyn, he is here to help you. Return to me when you have become more experienced in our art, I will be able to further instruct you on how to progress through your early ranks, as well as in some of the various [trades] you will have available to you.");
		quest::summonitem(5140); #Iron Cudgel of the Petitioner
		quest::ding();
		quest::faction(445,100); #Scaled Mystics
		quest::faction(441,25); #Legion of Cabilis
		quest::exp(100);
	}
	elsif(plugin::check_handin(\%itemcount, 18462 => 1, 22917 => 1)){
		quest::emote("smiles at your dedication to Cazic Thule and hands you a small gem.");
		quest::summonitem(7881);
		quest::exp(20000);
		quest::ding();
		quest::faction(444,20);
		quest::faction(441,10);
	}
	elsif(plugin::check_handin(\%itemcount, 18359 => 1, 22916 => 1)){
		quest::emote("smiles at your dedication to Cazic Thule and hands you a small gem.");
		quest::summonitem(7881);
		quest::exp(20000);
		quest::ding();
		quest::faction(444,20);
		quest::faction(441,10);
	}
	elsif (plugin::check_handin(\%itemcount, 14790 =>1 )) {
		quest::emote("stares down at the note, confused, until he recognizes the writing and gasps in shock!");
		quest::say("You spoke to the Brothers? You, a simple Legionnaire? Well, no matter, you are here to test your virtue of sacrifice and we will take pleasure in it as we have for generations even before the Fallen Brothers. One of our greatest allies in pain is disease. In the woods outside our fair city is a small tribe of goblins. There is a certain goblin famed for his [unique weapon]. Take this knife and use it to cut this from the goblin. Then return his weapon, the knife, a sapphire, and an opal to me.");
		quest::summonitem(14784);
	}
	elsif (plugin::check_handin(\%itemcount, 14784 =>1, 14785 =>1, 10034 =>1, 10030 =>1 )) {
		quest::say("Well done");
		quest::ding();
		quest::summonitem(14786);
		quest::exp(10000);
	}
	elsif (plugin::check_handin(\%itemcount, 14795 =>1 )) { # Illegible Note: Pauldron
		quest::emote("chuckles scornfully and says, 'So, the brothers still seek their redemption? Fools! They know nothing of sacrifice and because of this Cazic-Thule will never forgive them. No matter. You are here now and wish to learn. You must brew a [special potion] for us and make use of it in the name of the Mystics. Once you witness the creation's glory you will know sacrifice.'");
	}
	elsif (plugin::check_handin(\%itemcount, 14805 =>1, 10033 =>2 )) { # Froglok Goo, 2 Fire Emeralds
		quest::say("Ahhh, yes, wonderful work indeed, Legionnaire. It's amazing your brood was not chosen to be blessed as a Scaled Mystic. Here is your reference, $name. Remember the suffering and pain you have caused in the name of your creator.");
		quest::summonitem(14787); # Vek's Reference: Pauldrons
		quest::ding();
		quest::exp(10000);
	}
  plugin::return_items(\%itemcount);
}

#Submitted by Jim Mills, with thanks to BWStripes
