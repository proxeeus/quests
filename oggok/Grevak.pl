############################################
# ZONE: Oggok (oggok)
# Database: AXClassic 3.11b
# LAST EDIT DATE: August 13, 2009
# Version 1.2
# Developer: Asram
#
# *** NPC INFORMATION ***
#
# NAME: Grevak
# ID: 49037
# Type: Shadowknight Guild Master
# Race: Ogre
# Level: 61
#
# *** ITEMS GIVEN OR TAKEN ***
#
# Lizard Tail ID - 13354
# Large Tattered armor ID - 2125, 2126, 2127, 2129, 2131, 2133, 2134
# Mystic Doll ID - 13367
# Backpack ID - 17005
# Spell: Disease Cloud ID - 15340
# Spell: Invisibility vs Undead ID - 15235
# Spell: Leering Corpse ID - 15491
#
# *** QUESTS INVOLVED IN ***
#
# Lizard Tails #2
# Lizardman Mystic Shaman Dolls
#
# *** QUESTS AVAILABLE TO ***
#
# Must be Indifferent or better
#
###########################################


sub EVENT_SAY {
  if(($text=~/Hail/i) && ($faction <=5)) {
    quest::say("Need new members we do not. Powerful enough are we with Grevak. Still. peons needed. Are you a [new peon] or are you an [outsider]? Speak up!! Fool!! No time Grevak has!!");
      }
  elsif(($text=~/i am a new peon/i) && ($faction <=5)){
    quest::say("So you think you can be greater than Grevak!! Touch you not and still I can smash you. I am a Greenblood shadowknight!! Peon are you. Peons go to swamps and slay lizardmen. You return with four lizardmen tails and a reward is yours. You return with two lizardman shaman dolls and a great reward is yours.");
      }
  elsif($text=~/i am an outsider/i){
    quest::say("Go away or soon your pain will find you.");
    quest::emote("glowers at you menacingly as his already-limited patience approaches an end.");
            }
   else {
   quest::say("Grevak mighty and you, $race, are not.  Go away until you more like Grevak.");
   quest::emote("stomps his foot.");
   }
      
}

sub EVENT_ITEM {
  if  (plugin::check_handin(\%itemcount, 13354 => 4)) {
   quest::say("Hmph! You still not as great as Grevak!! But you do gud. Here.");
   quest::givecash(0,6,0,0);
   quest::summonitem(quest::ChooseRandom(2125,2126,2127,2129,2131,2133,2134)); # A piece of Large Tattered armor
   quest::ding();
   quest::exp(500);
   
   quest::faction(228,30);     # Increase faction -- Clurg
   quest::faction(261,30);    # Increase faction -- Greenblood Knights
   quest::faction(308,-30);   # Decrease faction -- Shadowknights of Night Keep
   quest::faction(274,-10);   # Decrease faction -- Kazon Stormhammer
    }
elsif(plugin::check_handin(\%itemcount, 13367 => 2))
   {
   quest::say("You no getting big head!! Me still bash you gud! You no longer peon....you BIG peon now! Har! Har!......ok den, here great reward.");
   quest::givecash(0,0,4,0);
   quest::summonitem(quest::ChooseRandom(17005,15340,15235,15491)); # Backpack, Disease Cloud, Invisibility vs Undead, Leering Corpse
   quest::exp(500);
    quest::ding();
   quest::faction(228,30);    # Increase faction -- Clurg
   quest::faction(261,30);    # Increase faction -- Greenblood Knights
   quest::faction(308,-30);    # Decrease faction -- Shadowknights of Night Keep
   quest::faction(274,-10);    # Decrease faction -- Kazon Stormhammer
    }

  #do all other handins first with plugin, then let it do disciplines
  plugin::try_tome_handins(\%itemcount, $class, 'Shadowknight');
  plugin::return_items(\%itemcount);

}
#END of FILE Zone:oggok  ID:49037 -- Grevak 
