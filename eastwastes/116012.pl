#Firbrand the black for ring 8

sub EVENT_SPAWN {
  # Only the one Gloradin spawns for ring 8 goes away again. The normal ones have a spawn point.
  if ($npc->GetSpawnPointID() == 0) {
    quest::settimer(98,2);
  }
}

sub EVENT_TIMER {
  $check = $entity_list->GetMobByNpcTypeID(116575);
  if ($timer == 98 && $check) {
    quest::stoptimer(98);
    quest::settimer(94,1000);
  }
  elsif($timer == 98) {
    quest::stoptimer(98);
  }
  elsif ($timer == 94) {
    quest::depop();
  }
}