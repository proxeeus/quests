# Tin Banker Assistant
# receives A Metal Key for Necro Skull Cap 5
# obtain A Dusty Tome (55978)

sub EVENT_SAY {
  if ($text=~/hail/i) {
    quest::say("Insert Metal Key *whirrrr*."); 
  }
}

sub EVENT_ITEM {
  if (plugin::check_handin(\%itemcount, 12849 => 1)) { # Metal Key
    quest::say("*Whirrrr*");
    quest::summonitem(55978); # Item: Dusty Tome
    quest::givecash(6,6,6,0); # 6 gold 6 silver 6 copper, as the wiki has it
    quest::exp(500);
    quest::ding();
  }
  plugin::return_items(\%itemcount);
}

# END of FILE zone:overthere ID: 93151 -- Tin_Banker_Assistant.pl