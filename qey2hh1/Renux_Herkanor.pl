#Grandmaster Assassin's Seal
#Zone: West Karana
#Short Name: qey2hh1
#Zone ID: 12
#
#NPC Name: Renux Herkanor
#NPC ID: 12032

sub EVENT_SAY {
  $makepoison = $client->GetSkill(56);
  if ($faction <= 2 && $makepoison >= 278) {
    if($text=~/Hail/i) {
      quest::say("Master Hanns is going to kill me! I let that dark assassin look at his prized poison collection and he lifted it all when I wasn't looking! He even snatched his Grandmaster's Vial! Master Hanns was so furious he grabbed one of his old blades from his collection and jabbed it at the wall so hard it shattered! I really need some help replacing all that was [ruined] or I have a feeling Master Hanns is going to send me on a suicide mission!");
    }
    if($text=~/ruined/i) {
      quest::say("Fantastic! I need to replace all those old poisons, the vial and that old scareling blade. I think the bottles had the following written on them Bane, Burn, Essence, Sloth, Rage, Swiftness, Disorientation, and Dimethyl. Please hurry!");
      quest::summonitem(17148);
    }
  }
  else {
    quest::say("Go away! We don't have time for the likes of you.");
  }
} 

sub EVENT_ITEM {
  # The hand-in of 24072 (Make Poison 278) for the Grandmaster Assassin's Seal (24073, Summon Coffin Bottles) is
  # removed: a later rogue quest whose spell the 2001 client doesn't have. Spell audit, 2026-12-20.
  plugin::return_items(\%itemcount);
}
sub EVENT_COMBAT {
  if ($combat_state == 1) {
    quest::say("When was the last time you had your heart handed to you by a woman?");
  }
}

sub EVENT_DEATH_COMPLETE {
  quest::say("You can't break the Circle...  kill one, and...  there will always be another to take his place...  and...  take revenge.");
}
#END of FILE zone: ID:12 -- Renux_Herkanor.pl
