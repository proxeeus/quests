sub EVENT_COMBAT {
  if($combat_state == 1) {
    quest::say("Dullard.  I may be a scholar but I can still make your soul writhe in pain.");
  }
}

sub EVENT_SAY {
  if($text=~/hail/i) {
    quest::say("Hello. Please leave me be. I am studying several interesting essays on mana storage devices.");
  }
  elsif($text=~/matter of the soul/i && $faction <= 3) { #kindly or better
    quest::say("Hrmm. That's a phrase I have not heard for some time, and one I thought I would not hear again, any time soon. So another fool seeks Azrax's legacy, eh? Well, so be it. Take this and follow its instructions. When you are finished reading and scribing, give it back to me.");
    quest::summonitem(18956); #Tattered Book
  }
  elsif($text=~/crystal of capturing/i && $faction <= 3) {
    quest::say("Ah. An interesting little item. Of great use in so many different ways. Its creation is a thing of some mystery. Few in the land know the particulars of its making. Find yourself the enchanter Jalen Goldsinger. Often he roams the misty forests of Tox.");
  }
}

sub EVENT_ITEM {
  if($faction <= 3 && plugin::check_handin(\%itemcount, 18956 => 1)) { #Tattered Book, kindly or better
    quest::say("For your sake, I wish you a quick and painless death. For mine, I wish you a slow and painful one, as a warning to any fool who wishes to follow in your path.");
    quest::summonitem(17803); #Soul Trap
  }
  plugin::return_items(\%itemcount);
}
#END of FILE Zone:paineel  ID:75029 -- Ernax_the_Scholar
