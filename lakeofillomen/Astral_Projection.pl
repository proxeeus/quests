sub EVENT_SAY {
 if($text=~/hail/i){
  quest::emote("ignores you.");
 }
}

sub EVENT_ITEM {
 if(plugin::check_handin(\%itemcount, 1687 => 1)){
  # Monk Epic 1.0
  quest::depop_withtimer();
  # The fight is on the platform, wherever the projection stands
  # Spawn: Vorash
  quest::spawn2(85211,0,0,-542,-807,79.13,0);
  # Spawn: Deep
  quest::spawn2(85223,0,0,-537,-802,79.13,0);
 }
  else {
    quest::say("I have no use for this, $name.");
    plugin::return_items(\%itemcount);
  }
}
# End of File