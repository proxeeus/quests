##########################################
# ZONE: North Qeynos (qeynos2)
# DATABASE: PEQ-YKESHA-beta1
# LAST EDIT DATE: September 30, 2007
# VERSION: 1.1
# DEVELOPER: Congdar
#
# *** NPC INFORMATION ***
#
# NAME: Tomer Instogle
# ID: 2030
# TYPE: Monk
# RACE: Human
# LEVEL: 1
#
# *** ITEMS GIVEN OR TAKEN ***
#
# Ruined Backpack ID-13769
#
# *** QUESTS INVOLVED IN ***
#
# Tomer's Rescue
#
# *** QUESTS AVAILABLE TO ***
#
# Anyone at amiable faction or better
#
############################################

sub EVENT_SAY {
   # Tomer talks to everybody. FindTomer is 1 after Seta_Bakindo has sent the player, and 2 after Seta has heard of the rescue
   if(!defined $qglobals{"FindTomer"} || $qglobals{"FindTomer"} == 1) {
      if($text=~/Hail/i) {
         quest::say("Ahhhgggg.. Those mangy [dogs] put up a tough fight.. If I don't make it back to the [Clan House] soon, it'll all be over for me.");
      }
      if($text=~/dogs/i or $text=~/mutts/i) {
         quest::say("It's those Darkpaws.. They've beat me pretty badly.. but they'll get theirs soon enough!");
      }
      if($text=~/clan house/i) {
         quest::say("I am a new member of the Silent Fist Clan.. I need someone from my guild to help me find my way back.");
      }
      if($text=~/Seta sent me to find you/i) {
         quest::say("Oh.. Thank goodness you found me.. I'm lost and weak, those [mutts] are a vicious lot.. an you carry my [backpack] for me?");
      }
      # He only trusts players at amiable or better
      if($faction > 4 && $text=~/backpack|lead (me|you) back/i) {
         quest::say("Don't take this personally, but I can't trust you with such matters.");
      }
      elsif($text=~/backpack/i) {
         quest::say("Thank you, friend.. Now, can you [lead me back to Master Seta] of the Silent Fist Clan? ");
         # Ruined Backpack ID-13769
         quest::summonitem(13769);
      }
      elsif($text=~/lead (me|you) back/i) {
         quest::say("Lead the way, and I shall follow. When we make it back, please inform Seta that you have rescued me.");
         # Initialize flag to Seta_Bakindo for this player
         quest::targlobal("SetaTomer", 1, "M30", 2086, $charid, $zoneid);
         # Have Tomer follow this player
         quest::follow($userid);
      }
   }
   # You must have the updated flag from Seta_Bakindo for this part quest
   elsif($qglobals{"FindTomer"} == 2) {
      if($text=~/Hail/i) {
         quest::say("Yes, he saved my life.. I owe him much thanks. Please return my pack to me now, good friend.");
      }
   }
}

sub EVENT_ITEM {
   # You must have the updated flag by Seta_Bakindo and have Tomer's Ruined Backpack ID-13769 to complete this quest
   if($qglobals{"FindTomer"} == 2 && plugin::check_handin(\%itemcount, 13769 => 1)) {
      quest::ding();
      quest::say("Oh, you have the makings of a true hero.. The Silent Fist Clan is proud to have you as ally. May your soul guide and protect you through these chaotic times.");
      quest::exp("100");
      
      quest::faction(309,35); # Silent Fist Clan faction
      quest::faction(262,5); # Guards of Qeynos
      quest::faction(361,1); # Ashen Order faction
      
      # We are finished with this flag set by Seta_Bakindo
      quest::delglobal("FindTomer");
      # Release Tomer from following the player... he will walk back to his spawn point
      quest::sfollow();
   }
   plugin::return_items(\%itemcount);
}

sub EVENT_COMBAT {
   if ($combat_state == 1) {
      quest::say("With my last bit of strength, I will slay thee.");
   }
}

sub EVENT_DEATH_COMPLETE {
   quest::say("Aaarrrgggg...  I have failed... the Silent Fists...  forgive...  me...  Lu'Sun...");
}

# END of FILE Zone:qeynos2  ID:2030 -- Tomer_Instogle
