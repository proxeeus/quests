sub EVENT_ITEM {
  if(plugin::check_handin(\%itemcount, 18901 => 1))
	{
	quest::say("I.. but.. she.. You can take this. I guess I don't need it any more.");
	quest::summonitem(14640); #silver amber ring
	quest::ding(); quest::exp(30000);
	}
  plugin::return_items(\%itemcount);
}

#end quest -- Guard Settine.
