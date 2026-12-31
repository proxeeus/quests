# Appears when Larik Z`Vole dies and runs to the Teir`Dal camp along grid 86, which also removes him there.
sub EVENT_SPAWN {
  quest::settimer("KeepRunning", 10);
  quest::SetRunning(1);
}

sub EVENT_TIMER {
  if(quest::IsRunning()==0) {
    quest::SetRunning(1);
  }
}

sub EVENT_ITEM {
  plugin::return_items(\%itemcount);
}