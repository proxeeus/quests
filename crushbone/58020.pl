# female dwarven slave
sub EVENT_SAY{
  if($text=~/Hail/i){
    quest::say("Slavedrivers are just lackeys for the [taskmaster]. He is the real orc in charge.");
  }
  if($text=~/taskmaster/i){
    quest::say("The taskmaster?? He is that large orc who runs around with that [bronze earring] in his ear.");
  }
  if($text=~/what bronze earring/i){
    quest::say("Yeah, a bronze earring; He wears it like a newly crowned king. If I ever had that earring I know I would stand a chance at escape.");
  }
}
sub EVENT_ITEM{
  if($faction > 7){ # worse than dubious
    plugin::return_items(\%itemcount);
    return;
  }
  #Shackle key
  if(plugin::check_handin(\%itemcount, 20017 => 1)){
    quest::say("Good work!! I shall be on my way. Farewell my friend!!");
    quest::givecash(0,11,0,0);
    quest::ding(); quest::exp(10000);
    quest::faction(312,1); # Storm Guard
    quest::faction(274,1); # Kazon Stormhammer
    quest::faction(293,1); # Miners Guild 249
    quest::faction(290,1); # Merchants of Kaladim
    quest::faction(232,-1); # Craknek Warriors
    quest::depop_withtimer();
  }
  #Taskmaster earring
  elsif(plugin::check_handin(\%itemcount, 10351 => 1)){
    quest::say("You killed the taskmaster?!  Absolutely amazing! The orcs will be fighting among themselves for power now and I can disappear in the commotion. Thanks, friend! Take this for your deeds!");
    quest::summonitem(18906);
    quest::ding(); quest::exp(15000);
    quest::depop_withtimer();
  }
  #A copper or a wrong item
  else{
    quest::say("What is this!!? Get me key number 17!!");
  }
  plugin::return_items(\%itemcount);
}

sub EVENT_COMBAT 
{
  quest::say("Time to die $name.");
}

sub EVENT_DEATH_COMPLETE
{
	quest::say("My comrades will avenge my death.");
}