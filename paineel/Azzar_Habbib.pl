sub EVENT_COMBAT {
if($combat_state == 1){
  quest::say("Behold the power of the Dreadful Hat!");
}
}

sub EVENT_SAY {

if($text=~/Hail/i)
{quest::say("I'm not in any mood for conversation. My favorite hat was torn right from my head by a gigantic bat the other night and I am quite upset.");
}


if($text=~/other tasks?/i)
{quest::say("I will sew you your own personal dreadful cap if you bring me the necessary components. I will need the pelt of a feared beast, some gold thread, and an imbued amber.");
}

if($text=~/what hat/i)
{quest::say("It is a marvelous cap sewn from the finest textiles and imbued with the divine power of our lord of fear. Cazic Thule!");
}
               }


sub EVENT_ITEM {
  if($faction <= 5 && plugin::check_handin(\%itemcount, 1528 => 1)) { #Azzar's Dreadful Hat, indifferent or better
    quest::emote("gasps in astonishment");
    quest::say("You...you..found my hat!! This is the most I can repay you but perhaps I can reward you further for some [other tasks]?");
    quest::summonitem(1530); #Black Lace Sash
    quest::faction(265,1);  #Heretics
    quest::faction(231,-3); #Craftkeepers
    quest::faction(233,-3); #Crimson Hands
    quest::faction(242,-3); #Deepwater Knights
    quest::faction(254,-3); #Gate Callers
    quest::exp(500);
  }
  elsif($faction <= 5 && plugin::check_handin(\%itemcount, 19076 => 1, 12096 => 1, 22502 => 1)) { #Bear Paw's Pelt, Gold Thread, Imbued Amber, indifferent or better
    quest::say("Here is your dreadful cap as I have promised.");
    quest::summonitem(1529); #Dreadful Cap
    quest::faction(265,3);  #Heretics
    quest::faction(231,-3); #Craftkeepers
    quest::faction(233,-3); #Crimson Hands
    quest::faction(242,-3); #Deepwater Knights
    quest::faction(254,-3); #Gate Callers
    quest::exp(500);
  }
  plugin::return_items(\%itemcount);
}#END of FILE Zone:paineel  ID:75011 -- Azzar_Habbib
