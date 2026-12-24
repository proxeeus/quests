#Oracle of Ry'Gorr for ring 8

sub EVENT_SPAWN {
  # Only the one Gloradin spawns for ring 8 goes away again. The normal ones have a spawn point.
  if ($npc->GetSpawnPointID() == 0) {
    quest::settimer(99,2);
  }
}

sub EVENT_TIMER {
  $check = $entity_list->GetMobByNpcTypeID(116575);
  if ($timer == 99 && $check) {
    quest::stoptimer(99);
    quest::settimer(92,1000);
  }
  elsif($timer == 99) {
    quest::stoptimer(99);
  }
  elsif ($timer == 92) {
    quest::depop();
  }
}