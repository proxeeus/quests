# Fresh Baked Muffins, The Bread Shipment and Gretta's Baking Supplies. Text, coin and factions from the wiki; the wiki gives faction amounts
# for the muffins only, the other two use the same. Exp: 22800 is what the bread quests of Halas and Neriak give, 500 for the supplies is our own.

sub EVENT_SAY {
	if($text=~/hail/i) {
		quest::say("Greetings, $name. I'm Gretta Mottle. Tumpy has been kind enough to let me set up my bakery in his fine establishment here. Unfortunately, with that nasty plague corruptin' the crops in the Plains of Karana, things are goin' a bit slow for me. I keep runnin' out of bread and muffins to sell. Because of flour bein' easily spoiled now, it takes longer to make 'em just right. My assistant Buggle is still learnin' how to cook. Hehe.. All he can make is Meat Pie. If I don't get any [help to bake] soon I won't be able to keep the supply up with the demand.");
	}
	elsif($text=~/help to bake/i) {
		quest::say("Glad to hear it. Are ye thinkin' of helpin' me to [bake muffins] or did ye want to [fetch some bread] for me?");
	}
	elsif($text=~/bake muffins/i) {
		quest::say("Ah, if ye want to help me with the bakin', take this Muffin Crate, fill it up with some of your freshly baked Muffins, then seal them in so they won't become stale. I sure hope you can make 'em good enough.");
		quest::summonitem(17881); # Muffin Crate
	}
	elsif($text=~/fetch some bread/i) {
		quest::say("The only one who can make bread almost as good as I can is Jarlen Meadowgreen. He lives a long way off though.. in the southern Plains of Karana. If ye travel there, tell him that you are there to pick up some bread loaves for me.");
	}
}

sub EVENT_ITEM {
	if(plugin::check_handin(\%itemcount, 1839 => 1)) { # Full Muffin Crate
		quest::emote("smells the aroma in the air and says, 'Mmm... Mmm... That sure smells good. You truly are a fine baker. Here, take this payment for such fine bakin.'");
		gretta_reward(22800);
		quest::givecash(0, 0, 7, 0);
	}
	elsif(plugin::check_handin(\%itemcount, 2050 => 1)) { # Gretta's Baking Supplies
		quest::say("Me bakin' supplies! Thank ye very much for bringin' em back to me. Buggle sure can be a clumsy fellow. Now I can get back to me bakin'.");
		gretta_reward(500);
		quest::givecash(0, 0, 7, 0);
	}
	elsif(plugin::check_handin(\%itemcount, 1838 => 1)) { # Bag of Bread Loaves, from Jarlen Meadowgreen
		quest::say("Well now, what do we have here? You actually went out of your way to fetch bread for me? Thank ye so kindly. Please accept this as payment for your service.");
		gretta_reward(22800);
		quest::givecash(0, 0, 0, int(rand(3)) + 1); # 1 to 3 platinum
	}
	plugin::return_items(\%itemcount);
}

sub gretta_reward {
	my $exp = shift;
	quest::ding();
	quest::faction(290, 2);  # Merchants of Kaladim
	quest::faction(312, 1);  # Storm Guard
	quest::faction(322, -1); # Miners Guild 628
	quest::faction(293, 1);  # Miners Guild 249
	quest::faction(274, 1);  # Kazon Stormhammer
	quest::exp($exp);
}
#END of FILE Zone:kaladima  ID:60000 -- Gretta_Mottle
