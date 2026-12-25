sub EVENT_ITEM{
  if(plugin::check_handin(\%itemcount, 18906 => 1)){
    quest::say("Why, that..! Bah! Fine. Stupid as a newborn gob. He's not gonna get this, then. Hey, you might as well take it. It was gonna be his reward fer a job well done.");
    quest::summonitem(9003); #Targ Shield, AC 7
    quest::ding(); quest::exp(30000);
  }
  plugin::return_items(\%itemcount);
}
