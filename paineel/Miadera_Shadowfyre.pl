#Quest for Paineel - Miadera Shadowfyre: The Summoning of Terror (Terror Forged Mask)
sub EVENT_SAY {
  if($text=~/hail/i) {
    quest::say("Ahhhahahaha! The terror that lays over this city like a blanket tingles my bones with vigor. I seek a fellow apostle of Cazic-Thule to assist me in the [summoning of Terror].");
  }
  if($text=~/summoning of terror/i) {
    quest::say("It will be a frightfully fulfilling summons. To do this, I need an eye of urd, some basalt drake scales, the lens of Lord Soptyvr, and a lock of widowmistress hair.");
  }
}

sub EVENT_ITEM {
  if($faction <= 4 && plugin::check_handin(\%itemcount, 10523 => 1, 19032 => 1, 14110 => 1, 14109 => 1)) { #Eye of Urd, Basalt Drake Scales, Lens of Lord Soptyvr, Widowmistress Hair, amiable or better
    quest::say("Yes! Can you feel the terror in the air, prickling your flesh, and standing your hair on end? The chanters have summoned the avatar of Terror! Quickly take this mundane mask to him and he shall forge it into a valuable symbol to be worn by loyal apostles of Terror!");
    quest::summonitem(14106); #Mundane Mask
    quest::ding();
    quest::faction(265,400);  #Heretics
    quest::faction(242,-400); #Deepwater Knights
    quest::faction(254,-400); #Gate Callers
    quest::faction(231,-400); #Craftkeepers
    quest::faction(233,-400); #Crimson Hands
    quest::exp(1000);
    quest::unique_spawn(75170,0,0,421,1182,-37,256); #Avatar of Terror
  }
  plugin::return_items(\%itemcount);
}
#END of FILE Zone:paineel  ID:75070 -- Miadera_Shadowfyre
