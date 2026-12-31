sub EVENT_SAY {
  if ($text=~/hail/i) {#need correct text
    quest::say("Hello Traveler.  Don't mind me, I'm just working on some [clothes]");
  }
  if ($text=~/clothes/i) {
    quest::say("Well, more like [gloves] actually, they are my specialty.");
  }
  if ($text=~/gloves/i) {
    quest::say("Aye, gloves.  I would be happy to make you a pair if you can bring me a lion skin and 96 gold pieces.  I also make them from [bear] skin, [wolf] skin, or [rat] skin.");
  }
  if ($text=~/bear/i) {
    quest::say("If you would like gloves from bear skin I require a bear hide and 25 gold pieces.");
  }
  if ($text=~/rat/i) {
    quest::say("I will need 6 gold, and a giant rat pelt.");
  }
  if ($text=~/wolf/i) {
    quest::say("I will require 13 gold pieces and a wolf pelt.");
  }
}

sub EVENT_ITEM {
  my @slots = ([$item1, $item1_charges], [$item2, $item2_charges], [$item3, $item3_charges], [$item4, $item4_charges]);

  # skin, gold, gloves, exp: high quality lion, bear and wolf skin, giant rat pelt. Exp and faction amounts are from P2002
  foreach my $order ([13766, 96, 2315, 2000], [13752, 25, 2314, 1500], [13755, 13, 2313, 1000], [13054, 6, 2312, 500]) {
    my ($skin, $price, $gloves, $exp) = @$order;
    if (plugin::takeItemsCoin(0, 0, $price, 0, $skin => 1)) {
      quest::say("Ok! Let me see here.. Hmmm.. Oh, excellent.. Here you go. Some of my finest work, if I must say so myself.");
      quest::ding();
      quest::summonitem($gloves);
      quest::faction(269,5);  # Kithicor Residents
      quest::faction(302,1);  # Protectors of Pine
      quest::faction(272,1);  # Jaggedpine Treefolk
      quest::faction(324,-1); # Unkempt Druids
      quest::exp($exp);
      my ($used) = grep { $_->[0] == $skin } @slots; # one skin is used, the rest of its stack goes back
      $used->[0] = 0 if (--$used->[1] < 1);
      last;
    }
  }

  # Skins stack: the plugins would give back one of a stack, or nothing after a reward, so return each slot whole here
  my @left = grep { $_->[0] } @slots;
  quest::summonitem($_->[0], $_->[1]) foreach (@left);
  quest::say("I have no need for this, $name. You can have it back.") if (@left);
  %itemcount = ();
  plugin::returnUnusedItems(); # only the coin is left
}
