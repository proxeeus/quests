#Kizdean_Gix.pl
#Part of Thex Mallet and Messages For Neriak

sub EVENT_SAY {
  if($text =~/hail/i) {
     quest::say("If you have business then out with it!! If not, then please be gone. I have little time to waste on chitchat!");
  }
  if($text =~/Utalk Adarev Otcin/i) {
     quest::say("You speak the words of the Dead. You must be the assistance Loveal was to send. You must work quickly! Inside Befallen are the three pieces to the [Thex Mallet] which are to be returned to Loveal. Find Hubard L'rodd. He was my assistant. Give him this note and he should have information.");
     quest::summonitem(18891);#A Tattered Cloth Note
  }
  if($text =~/messages for neriak/i) {
     # The wiki has a Kizdean with a message and one without; how often each is there is a guess.
     if(int(rand(2)) == 0) {
        quest::say("It's about time a courier reached these wastelands of humanity. I have urgent news for the Dead. Take this message at once. Let no one stop you. Be on the lookout for the Feir'Dal [Silent Watch]! They have learned of our quest.");
        quest::summonitem(18889);#Sealed Letter
     }
     else {
        quest::say("Inform the Dead that I have no further information at this time. I shall continue with my work as directed. Please return regularly, for I am expecting to break new ground.");
     }
  }
  if($text =~/silent watch/i) {
     quest::say("The Koada'Dal have created an elite band of paladins, greater even than our own Teir'Dal Dragoons. They exist on the edge of righteousness. They will perform despicable acts in the name of their deity, barely skimming the edge of evil.");
  }
}

sub EVENT_COMBAT {
  if ($combat_state == 1) {
    quest::say("I shall show you the pure fury of the Dead!!");
  }
}

sub EVENT_DEATH_COMPLETE {
  quest::say("Soon you shall learn the extent of the Dead's power.  Vengeance shall be theirs.");
}

#Done