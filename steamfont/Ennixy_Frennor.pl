#Ennixy_Frennor.pl
#Part of Innoruuk Regent

sub EVENT_SAY { 
	if($text=~/Hail/i){
		quest::say("Unless you have something to tell me about yourself that I could possibly be interested in, be gone!");
	}
	if ($text=~/hate be my guide/i){
		quest::say("So you work for Szorn eh? It's about time he sent someone to check up on me! The Koada'Dal in possession of the crate is on his way here right now to cut a deal with me. I have been trying to send word to Szorn for several days to send support as I do not plan on allowing the elf to leave these mountains alive. You have arrived just in time. Kill the elf and the crate is yours!");
		#Taking a bit of a guess here on the spawn location.  It might need to be tweaked.
		quest::unique_spawn(56150, 0, 0, -836, 1385, -110,0);
}
  if($text=~/wormwood/i) {
    quest::say("Interested in wormwood, are you? Harvesting and curing wormwood just happens to be one of my specialties. I guarantee that my wormwood has been cured to perfection to fully harness its natural properties. Here, have a sample and, if you like it, I have got plenty more for a reasonable price.");
    quest::summonitem(10265);
  }
}

sub EVENT_ITEM{
	quest::say("I don't need this."); #text made up
	plugin::return_items(\%itemcount);
	return 1;
}#END of FILE Zone:steamfont  ID:56099 -- Ennixy_Frennor 

