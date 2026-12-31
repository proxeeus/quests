# Quest for The Visiting Priestess
# Text and faction (apprehensive is enough) from the wiki
#

# Faction value using function.  The $faction DOES NOT WORK for Priests of Innoruuk (ID 256) in the release on 08/28/2009
my $facval;

sub EVENT_COMBAT {
  if ($combat_state == 1) {
    quest::say("Innoruuk!  I call forth your power to help me vanquish these false prophets!");
  }
}

sub EVENT_SAY {
  if ($text=~/hail/i) {
    quest::say("Hail, $name! Are you the [champion] that Najena sent for?");
  }
  elsif ($text=~/champion/i) {
    quest::say("Very well champion.  Have you [heard] of The Staff of Ankexfen?");
  }
  elsif ($text=~/not heard|never heard|haven't heard/i) {
    quest::say("No? Why am I not surprised? You look too weak and frail to be of any use. You probably could not even best one of those intoxicated, weak-minded goblins controlled by that pathetic eye called Xxorb. Away with you, useless creature!");
  }
  elsif ($text=~/heard|staff of Ankexfen/i) {
    quest::say("Long ago, there existed a race known as the [Ankexfen], after their progenitor Hazeg Ankexfen, who were created by Rallos Zek during the Elder Age. This race was quite intelligent and cunning. They quickly expanded their knowledge of magic and the other planes, yet constantly yearned for more power. So, along with their ogre counterparts, they set out to master the Plane of Earth. Alas, their attempts proved futile and the combined might of the other gods forced Rallos Zek back to the Planes of Power, leaving his creations to the whims of the other gods.");
  }
  elsif ($text=~/Ankexfen/i) { # What happened to the Ankexfen?
    quest::say("The wrath of the unnamed gods was grim. Thousands of ogres were instantly slain - their empire left to crumble under the hand of retribution. The giants were flung across the face of Norrath like seeds to the wind. The Ankexfen's fates were more severe. The entire race was exterminated, but from the ashes were born the four goblin races. What is known is that each goblin clan was stripped of any knowledge and was neither informed of the other clans nor of their own origins. Each clan was then transported to a separate environment to help preserve the gods' will. However, the gods were not without mercy and each clan was granted a section of the staff. Upon each staff, a crystal was placed. These staves served to aid the goblin clans in understanding their environments. These remnants of the staff of Ankexfen are what I desire. Bring them to me and the Priests of Innoruuk shall reward you.");
  }
}

sub EVENT_ITEM {
  $facval = quest::factionvalue();
  if ($facval >= 4) { # apprehensive or better, Priests of Innoruuk
     # 6323 - Ice Crystal Staff
     # 6324 - Fire Crystal Staff
     # 6335 - Slime Crystal Staff
     # 6336 - Water Crystal Staff
    if (plugin::check_handin(\%itemcount, 6323 => 1, 6324 => 1, 6335 => 1, 6336 => 1)) {
      quest::emote("cackles with glee as she slowly assembles the runed rods, and with a muttered incantation and a flash of light, disappears, leaving only a note that slowly drifts to the ground.");
      quest::summonitem(18401); # Scroll of Flayed Goblin Skin
      quest::faction(340, 20); #Priests of Innoruuk
      quest::faction(278, 20); #King Naythox Thex
      quest::faction(362, -60); #Priests of Marr
      quest::faction(226, -60); #Clerics of Tunare
      quest::faction(341, -60); #Priests of Life
      quest::faction(1522, -60); #Primordial Malice
      quest::exp(132775);   # 2.5% @ level 30
      quest::depop_withtimer();
    }
  }
  plugin::return_items(\%itemcount);
}

#END of FILE Zone:najena ID:44107 -- a_visiting_priestess 
