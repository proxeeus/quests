sub EVENT_SAY {
  if ($text=~/hail/i) {
    quest::emote("stops humming to himself and turns to look at you.");
    quest::say("Hey dere.");
  }
  elsif ($text=~/tune/i) { #Urako's Big Mistake
    quest::say("Yous like da toon me hum? Me hum gud! Me hears it sumtimes when me walks by da Dark Ones place. Dey gots strong majik back dere, me gets funny feeling in me tummy.");
    quest::unique_spawn(52113,0,0,-457,3,73,0); #The Minstrel, on the throne of the shaman guild
  }
}

sub EVENT_AGGRO {
  quest::say("I shall pluck you limb from limb!!");
}

sub EVENT_DEATH_COMPLETE {
  quest::say("Curse you!! Da bashers will have yer head.");
}

sub EVENT_SLAY {
  quest::say("Those who play with da Basher always gets bashed good!!");
}

#Submitted by: Jim Mills