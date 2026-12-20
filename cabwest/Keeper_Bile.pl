sub EVENT_SAY {
  if ($text=~/hail/i) {
    quest::emote("bows before you as a gesture of kindness and respect. 'Greetings. I am Bile, Keeper of the Apprentice Ranks. My knowledge is that of the first circle of necromancy. I was once a great necromancer, but now I have a greater calling to protect the words of Kotiz. I also conduct many tests to ensure the spells are deciphered correctly. I am in need of an apprentice to [collect components].'");
  }
  elsif ($text=~/collect components/i) {
    quest::emote("takes out a tattered scroll and looks upon its words. 'Hmm. Yes. I will need the following; One large scorpion pincer, one sabertooth cub canine and two brittle skulls. Bring these to me and I shall pay you and if I have an overscribed spell, I shall give you that also.'");
  }
}

sub EVENT_ITEM {
  # 2x Brittle Iksar Skull, Large Scorpion Pincer, Sabertooth Cub Canine
  if (plugin::check_handin(\%itemcount, 12739 => 2, 12659 => 1, 12426 => 1)) {
    quest::emote("tosses the items into a nearby box and reaches into a sack at his feet. He hands you your reward. 'This spell is going to need some major testing. I can always use more of the same components.'");
    # the 16 first-circle scrolls he sells (merchantlist 501014)
    quest::summonitem(quest::ChooseRandom(15338,15344,15339,15340,15225,15229,15346,15491,15502,15341,15342,15347,15348,15331,15221,15343));
    quest::faction(443,2); # Brood of Kotiz
    quest::faction(441,2); # Legion of Cabilis
    quest::ding();
    # wiki: 2-3% at level 8; 8300 x ExpMultiplier 0.5 x cabwest 1.33 = ~5520,
    # 2.5% of 223,080 (Iksar necromancer) or 3.0% of 185,900 (other races)
    quest::exp(8300);
  }
  plugin::return_items(\%itemcount);
}

#End of File zone:cabwest ID: 82038 -- Keeper Bile
