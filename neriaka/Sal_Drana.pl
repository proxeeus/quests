# The Bread Shipment (Neriak): text, factions and coin from the wiki, experience and faction amounts as for the same quest in Halas

sub EVENT_SAY {
	if($text=~/hail/i) {
		quest::say("Greetings to you. It seems we have a bit of a food shortage. I'm afraid I may be out of certain supplies. However, King Thex in his benevolent wisdom has authorized us merchants to look to the Teir`Dal and those friendly to our causes for assistance with this matter. Would you be [willing to assist] us?");
	}
	elsif($text=~/willing to assist/i) {
		quest::say("Very well. There are two ways you may help us to keep our supplies stocked. If you are a [baker] you may use your skills to personally keep our supplies maintained at acceptable levels. If you are willing to travel then you can help us keep the supply lines open by personally delivering [food shipments]. You will be compensated in either case.");
	}
	elsif($text=~/food shipment/i) {
		quest::say("An adventurous sort, very good. Then travel to the Southern Plains of Karana and locate the centaur baker there. He has a large supply of grain and we have been authorized to secure shipments of bread loaves from this individual. Tell him you are there to secure a shipment of bread loaves for the people of Neriak. You shall be compensated upon your return.");
	}
}

sub EVENT_ITEM {
	if(plugin::check_handin(\%itemcount, 1838 => 1)) { # Bag of Bread Loaves
		quest::say("You have returned and none too soon! Thank you very much, I will put this bread on sale immediately. Here is your reward as promised. Thank you very much.");
		quest::ding();
		quest::faction(236,2); # Dark Bargainers
		quest::faction(334,1); # Dreadguard Outer
		quest::faction(370,1); # Dreadguard Inner
		quest::exp(22800);
		quest::givecash(0,0,0,int(rand(3))+1); # 1 to 3 platinum
	}
	plugin::return_items(\%itemcount);
}

#END of FILE Zone:neriaka  ID:40066 -- Sal_Drana
