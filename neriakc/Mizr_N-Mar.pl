# Mizr_N'Mar
# Location: neriakc - Neriak Third Gate
# npcID: 42011
# spawngroupID: 42023
# Quests:
#    Part of quest for Incandescent Mask by Mystic414
#    Part of quest for Spell: Tashania   by darkonig

sub EVENT_SAY {
  if($text=~/Hail/i){
    quest::say("Have you come to buy a scroll from me?");
  }
  elsif ($text=~/coin/i){
    quest::say("So, you want a coin do you?")
  }
}

sub EVENT_ITEM {

  # Rune of Fortune (Bottom) for 50 gold in any coin, as on the wiki. Madame Serena in South Qeynos gives the Middle one, Enynti in
  # Mistmoore drops the Top one. The amounts of faction and experience aren't on the wiki.
  if($copper + 10 * $silver + 100 * $gold + 1000 * $platinum == 5000) {
    plugin::return_items(\%itemcount); # before the rune: return_items does nothing right after a reward
    quest::say("Ahhh - gold. Here is the rune you desire.");
    quest::summonitem(10532);
    quest::faction(344, 10); # Beta Neutral
    quest::exp(100);
  }

  # Tashania Quest
  # items needed:
  #     10791 Glowing Coin of Tash
  # items received:
  #     10792 Gleaming Coin of Tash
  # plus faction received:
  #     415   Temple of Solusek Ro
  # minus faction received:
  #     291   Shadowed Men
  # experience received:
  #     1000
  elsif($itemcount{10791} == 1) {
    quest::say("Ah - the Coin of Tash - and already enchanted by.. ? Tarn? Very good! I have enchanted it further - you must now take the coin to Raine Beteria in the Library of Erudin to get the final enchantment.");
    quest::summonitem(10792);
    quest::faction(415,  10);
    quest::faction(416, -10);
    quest::exp(1000);
    quest::givecash($copper, $silver, $gold, $platinum) if($copper || $silver || $gold || $platinum);
  }

  else {
    plugin::return_items(\%itemcount);
    # return_items never gives coin back. givecash sets Stop_Return, so it must come after return_items.
    quest::givecash($copper, $silver, $gold, $platinum) if($copper || $silver || $gold || $platinum);
  }

} 
