# The Visiting Priestess, last step. Zanotix_Ixtaz.pl calls this spirit for a Vial of Noble's Blood

sub EVENT_SPAWN {
  quest::settimer("leave", 6000); # 100 minutes, from P2002
}

sub EVENT_TIMER {
  quest::stoptimer("leave");
  quest::depop();
}

sub EVENT_ITEM {
  my $scroll = plugin::check_handin(\%itemcount, 18401 => 1); # Scroll of Flayed Goblin Skin
  plugin::return_items(\%itemcount); # before the reward: it gives nothing back right after one
  if ($scroll) {
    quest::emote("flares brightly as you place the scroll into the blue flames of the forge. The scroll quickly catches fire and burns out in a flash of white fire. In its place is left a hammer. As you snatch the hammer from the flames you hear the spirit begin to cackle wildly and fade away.");
    quest::summonitem(6403); # Blued Two-Handed Hammer
    quest::faction(236, 10); # Dark Bargainers: better on the wiki, the amount is the user's choice
    quest::exp(132775); # amount from P2002
    quest::depop();
  }
}
#END of FILE Zone:neriakb  ID:41106 -- vengeful_spirit
