sub EVENT_COMBAT {
  if($combat_state == 1) {
    quest::say("I will suck your soul into the endless torture that is my existence!");
  }
}

sub EVENT_ITEM {
  if(plugin::check_handin(\%itemcount, 7114 => 1)) { #Completed Soul Trap
    quest::say("Ahhh, sweet release. Wait.. what is this? No! Do not bind me to this filthy bit of leather! Release! Curse you and curse Azrax to damnation!!!");
    quest::summonitem(7105); #Mantle of Souls
    quest::ding();
    quest::faction(265,1);  #Heretics
    quest::faction(242,-3); #Deepwater Knights
    quest::faction(254,-3); #Gate Callers
    quest::faction(231,-3); #Craftkeepers
    quest::faction(233,-3); #Crimson Hands
    quest::exp(5000);
  }
  plugin::return_items(\%itemcount);
}
#END of FILE Zone:paineel  ID:75030 -- Tormented_Soul
