#########################################################################
# ZONE: Oggok (oggok)
# DATABASE:  AX-Classic 3.11b
# LAST EDIT DATE: August 10, 2009
# VERSION: 1.1
# DEVELOPER: Asram (Original Source Unknown but Not Me)
# REVISION NOTES: Added Clurg's Revenge
#
# *** NPC INFORMATION ***
#
# NAME: Clurg
# ID: 49049 
# RACE: 10  
# CLASS: 41
# LEVEL: 51
#
# *** ITEMS GIVEN OR TAKEN ***
#
# Ogre Head ID-13378 (Pungla's Head)
# Crude Stein ID-13355
# Ogre War Maul ID-6302
# Pearl ID-10024
# Warhammer ID-6006
# Barkeep Compendium ID-13379
# Stein of Moggok ID-13380
#
# *** QUESTS INVOLVED IN ***
#
# Clurg's Revenge
# Exotic Drinks
#

sub EVENT_SAY { 
if($text=~/Hail/i){
quest::say("Hello, friend. Have a drink. I have some [unique drinks]. Try one, and remember: You get rowdy...the [Bouncers] crush you.");
  }
if($text=~/unique drinks/i){
  quest::say("I have been all over Norrath and even served with some very great [barkeeps in Freeport]. I am the creator of the [Flaming Clurg] and Ogre Swill.");
  }
if($text=~/barkeeps in freeport/i){
  quest::say("Yes. I have journeyed to many taverns, but it was in Freeport where I acquired most of my art. I compiled all my drinks in a [special book].");
  }
if($text=~/special book/i){
  quest::say("I compiled all my drinks into one book. I lost this book while in Freeport. No doubt that some barkeep is experimenting with it. I would pay greatly for the return of my Barkeep Compendium.");
  }
if($text=~/bouncers/i){
quest::say("The Bouncers were organized by me. As I traveled to many of the world's taverns, I encountered great enforcers called bouncers. It was their duty to keep things under control. When I returned and rose to greatness after the creation of the [Flaming Clurg], I organized the Oggok Bouncers to keep the [rival guilds] under control.");
  }
if($text=~/flaming clurg/i){
quest::say("The Flaming Clurg was my greatest creation. It brought me great respect in Oggok. Unfortunately, I have heard tales of an [imposter drink] streaming down the alleys of Neriak.");
  }
if($text=~/imposter drink/i){
  quest::say("Bah! That damned Pungla! She imitates the Flaming Clurg with her own swill, and I can't have that.");
  if ($faction < 5) {
	quest::say("If someone returned to me with her head, I would reward them for their good tidings.");
	}
	else {quest::say("Find ways to help all in Oggok. Then we will have conversation.");
    }
  }
if($text=~/what rival guilds/i){
quest::say("Oggok has been the battleground for the feud between the Greenblood knights and shamans and the Craknek warriors. It is fueled by the superior intellect of the Greenbloods. Few remember that I. Clurg. was once dim. but now I speak with great words.");
  }
}


sub EVENT_ITEM
{
 if(plugin::check_handin(\%itemcount, 13378 => 1)) # Ogre Head (Pungla's Head, neriaka)
  {
   quest::say("Ahahaha! Dat witch sur did get wat was commin ta her!");
   quest::givecash(0,0,0,5);
   quest::summonitem(quest::ChooseRandom(13355,6302,10024,6006)); #Crude Stein, Ogre War Maul, Pearl, Warhammer
   quest::exp(12500);
   quest::ding();
   quest::faction(236, -71); #Dark Bargainers
   quest::faction(228, 10);  #Clurg
  }
if(($faction < 5) && plugin::check_handin(\%itemcount, 13379 => 1)){ #Barkeep Compendium; faction first, so that the book comes back below amiable
   quest::say("My book!! I never thought I'd see it again. Here, take this with my thanks.");
   quest::summonitem(13380); #Stein of Moggok
   quest::exp(12500);
   quest::ding();
   quest::faction(228, 10);  #Clurg
   quest::faction(232, 10);  #Craknek Warriors
   quest::faction(261, 10);  #Green Blood Knights
   quest::faction(337, 10);  #Oggok Guards
   quest::faction(274, -10); #Kazon Stormhammer
 }
plugin::return_items(\%itemcount);
}

#END of FILE Zone:oggok  ID:49049 -- Clurg 
