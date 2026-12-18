#Rysva_To-Biath.pl
#Book of Turmoil

sub EVENT_SAY { 
	if($text=~/Hail/i){
		quest::say("Hello.  Let me know if I can get you a drink.");
	}
}
sub EVENT_ITEM {
	if(plugin::check_handin(\%itemcount, 18200 => 1)){#
		quest::say("Take this note and be gone with you.");
		quest::summonitem(18201);#a note (book of Turmoil, Text: TomeOfAges2)
		quest::faction(370, 10);#Dreadguard Inner
		quest::faction(334, 10);#Dreadguard Outer
		quest::faction(236, 10);#Dark Bargainers
	}
	elsif(plugin::check_handin(\%itemcount, 13846 => 1)){#Dark Elf Decapitated Head
		quest::say("Take this book and be gone with you.");
		quest::summonitem(18202);#Book of Turmoil
		quest::faction(370, 10);#Dreadguard Inner
		quest::faction(334, 10);#Dreadguard Outer
		quest::faction(236, 10);#Dark Bargainers
		 quest::ding(); quest::exp(72900);#10% of level 10 xp
		#The mob you kill for this quest is trivial at even level 10, or should be.  Giving a percentage of level 40
		#xp seems too much.
	}
	# Test the coin first: check_handin removes the books from %itemcount, so they couldn't be returned after it.
	elsif($platinum >= 1000 && plugin::check_handin(\%itemcount, 19071 => 1, 19070 => 1)) {
		quest::say("I have done what you asked, now begone from this place, I can bear your stink no longer.");
		quest::summonitem(18302);#Book of Scale
	}
	else {
		if($itemcount{19071} && $itemcount{19070}) {
			quest::say("Phagh! This is not enough. Get out of my sight!");
		}
		else {
			quest::say("I don't need this.");#text made up
		}
		plugin::return_items(\%itemcount);
		# return_items never gives coin back. givecash sets Stop_Return, so it must come after return_items.
		if($copper || $silver || $gold || $platinum) {
			quest::givecash($copper, $silver, $gold, $platinum);
		}
	}
}#END of FILE Zone:neriakb  ID:41042 -- Rysva_To`Biath 
