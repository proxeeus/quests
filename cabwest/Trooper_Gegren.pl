sub EVENT_SAY { 
if($text=~/Hail/i){
quest::say("Do not approach the Tower of Death unless you have been summoned to rebirth.  My brother was unfortunate enough to venture into their halls and he has never been seen again.");
}
}

sub EVENT_ITEM {
  # No trade in the era sources (wiki, EverQuest.chm, P2002): give everything back.
  plugin::return_items(\%itemcount);
}

sub EVENT_DEATH_COMPLETE 
{
	quest::say("You have not won.  Consider yourself wanted by the Legion of Cabilis.");
}

sub EVENT_SLAY
{
	quest::say("Another victory for the Legion of Cabilis.");
}

sub EVENT_COMBAT {
   if($combat_state == 1) {
   quest::say("Cease and desist!!");
   }
}

#END of FILE Zone:cabwest  ID:5105 -- Trooper_Gegren 

