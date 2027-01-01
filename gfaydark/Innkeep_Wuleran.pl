# The Bread Shipment (Kelethin). Text, factions and coin from the P99 wiki; it gives no amounts for the factions.
sub EVENT_SAY {
	if($text=~/hail/i) {
		quest::say("This food shortage has finally started affecting even us, all the way over here in Faydwer. We are finding ourselves in [short supply] of certain goods. This is really hurting our business.");
	}
	elsif($text=~/short supply/i) {
		quest::say("It would really be a big help if you could find a way to assist us in restocking our supply of baked goods. If you [can bake] or if you are [willing to travel] to help us out, that would be truly grand.");
	}
	elsif($text=~/travel/i) {
		quest::say("If you happen to travel to the continent of Antonica, look up a centaur by the name of Jarlen Meadowgreen. He is an excellent baker and his bread loaves are beyond compare. Tell him you are there to get a shipment of bread loaves and return his product to me. I'll make sure you are compensated for your efforts.");
	}
}

sub EVENT_ITEM {
	if(plugin::check_handin(\%itemcount, 1838 => 1)) { # Bag of Bread Loaves, from Jarlen Meadowgreen
		quest::say("Excellent, I see you made it back safely. Thank you so much, here is your payment as promised. Now I can get back to business as usual.");
		quest::ding();
		quest::faction(276,1);  # Kelethin Merchants
		quest::faction(246,1);  # Faydark's Champions
		quest::faction(326,1);  # Emerald Warriors
		quest::faction(5002,1); # Anti-Mage
		quest::exp(35000); # as for Innkeep Morpa in the Feerrott
		quest::givecash(0,0,0,int(rand(3))+1); # 1 to 3 platinum
	}
	plugin::return_items(\%itemcount);
}
#END of FILE Zone:gfaydark  ID:54146 -- Innkeep_Wuleran
