sub EVENT_SAY {
  if ($text=~/hail/i) {
    quest::emote("sighs heavily and after a long while says, 'Leave us, Iksar. Leave us to our eternal damnation.'");
  }
  if ($text=~/curse/i) {
    quest::emote("twists his face into a frown and says, 'You read what's written, Iksar. It's clear enough so we won't bother to explain the details. We can only stand our guard and hope for [redemption].'");
  }
  if ($text=~/redemption/i) {
    quest::emote("grits his teeth and snaps, 'It's very simple, $name! We are fallen! We seek redemption! We guard our 'brothers' here among the Howling Stones until we are relieved. Whether that will ever happen, we do not know. We can only hope that by providing the great warriors of the legion with our [ancient armor], we will earn salvation.'");
  }
  if ($text=~/ancient armor/i) {
    quest::say("You wish the armor of our ancestors? The armor donned by the Guard whose duty was to protect the Chosen? A warrior relies not on strength alone, but many virtues. If a warrior learns to balance each virtue, then he may be fit to guard the Chosen. Each piece of armor reflects a [virtue], and each virtue must be learned before the armor is given.");
  }
  if ($text=~/virtue/i) {
    quest::say("The armor I keep are the symbols of focus, sacrifice, and perseverence. The [helm], [pauldrons], [vambraces], and [breastplate]. You must bring me proof that you know these virtues before attaining the armor I keep. I also will need a piece of Banded armor of the type you desire. My brother keeps the other pieces.");
  }
  if ($text=~/trooper/i) {
    quest::say("I can provide [breastplate], [pauldrons], [helm], or [vambraces]");
  }
  if ($text=~/breastplate/i) {
    quest::say("The monk is the master of focus, the shaman of sacrifice and the shadowknight of righteousness. Lastly, our brothers of the dark know confidence. It is then our duty to know perseverance more than any other. When others fall from spear and sword, we must stand. When others are washed away by fire and ice, we must stand. When others are frustrated and confused, we must continue on. There is a warrior in the swamp near the city. He is an exile, like my brother and I. He knows more about it.");
    quest::summonitem(14789); # Illegible Note: Breastplate
  }
  if ($text=~/helm/i) {
    quest::say("You must first learn focus before being awarded the legionnaire scale helm. The Swifttails are the masters of focus and as such you will learn from the Grand Master of the Court. It has been so long, I do not know who is Grand Master now. Whoever it is, give him this note and follow his instruction. Once you have learned, return to us and the helm will be yours.");
    quest::summonitem(14788); # Illegible Note: Helm
  }
  if ($text=~/pauldron/i) {
    quest::say("Upon our shoulders we carry the virtue of sacrifice. Our bodies are ruined in the name of our Lord. Pain and suffering please him and our ancestors. Without knowing sacrifice, a warrior can never protect his charge from harm as he sees himself as greater than his duty. The mystics embody sacrifice. Find their highest authority and give him this note. He will recognize it.");
    quest::summonitem(14795); # Illegible Note: Pauldron
  }
  if ($text=~/vambraces/i) {
    quest::say("Our arms carry more than the weapons of war and the hands that make use of them. We sacrifice the strength in our arms to carry our duties and obligations. Unless we can sacrifice our own bodies and abilities to carry these ideals, we will never be fit to protect the Chosen. Take this note to the master of the mystics in Cabilis, he will teach you a lesson in sacrifice.");
    quest::summonitem(14790); # Illegible Note: Vambraces
  }
}

sub EVENT_ITEM {
  if (plugin::check_handin(\%itemcount, 14783 =>1, 3053 =>1  )) {
    quest::say("Well done");
    quest::summonitem(4976);
    quest::ding();
    quest::exp(10000);
  }
  if (plugin::check_handin(\%itemcount, 14786 =>1, 3060 =>1 )) {
    quest::say("Well done");
    quest::summonitem(4979);
    quest::ding();
    quest::exp(10000);
  }
  if (plugin::check_handin(\%itemcount, 14783 =>1, 3056 =>1 )) {
    quest::say("Well done");
    quest::summonitem(4977);
    quest::ding();
    quest::exp(10000);
  }
  if (plugin::check_handin(\%itemcount, 14787 =>1, 3057 =>1 )) { # Vek's Reference: Pauldrons, Banded Mantle
    quest::emote("takes the note in his pincers carefully and looks it over. After a moment he bows his head, closing his eyes.");
    quest::summonitem(4978); # Trooper Scale Pauldron
    quest::ding();
    quest::exp(10000);
  }
  plugin::return_items(\%itemcount);
}
