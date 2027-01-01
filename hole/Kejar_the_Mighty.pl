sub EVENT_SAY {#need correct text for all parts
  if ($text=~/hail/i) {
    quest::say("I do not have time to talk to you, I am looking for something that I [lost]");
  }
  if ($text=~/lost/i) {
    quest::say("Yes, lost.  I am missing my robes if you could bring them to me I would reward you.");
  }
}

sub EVENT_ITEM {
  if (plugin::check_handin(\%itemcount, 1360 => 1)) {
    quest::say("You found it, I am so pleased! Here is your reward");
    # three hunks of metal to one robe, as in the wiki's hand-ins
    quest::summonitem(quest::ChooseRandom(8961, 8961, 8961, 8960));
    quest::ding();
    quest::exp(369005);
  }
  plugin::return_items(\%itemcount);
}
