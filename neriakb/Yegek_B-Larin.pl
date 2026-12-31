# Yegek's Test, Part 1 and 2. Text, items and coin are from the wiki; exp, faction amounts, the coward's place and his
# announcement are from P2002, and so is the refusal, which is this guild's usual one.

sub EVENT_SAY { 
  if($text=~/Hail/i){
    quest::say("Welcome. A brother of the Indigo you must be. Why else would one dare to roam the corridors of the Cauldron of Hate? You were most likely sent to speak with Yegek. If so. speak up and tell Yegek who [sent] you.");
  }
  elsif($text=~/\bsent\b|seloxia/i){
    if($faction <= 4){ #amiable or better
      quest::say("Good. Let us begin your training. Take this and fill it with three fire beetle eye and three bone chips found on the creatures that infest Nektulos Forest. Combine the items in the bag, and give it to me. Hold onto the basic short sword you first received from Seloxia for you will need this for the next part of your training.");
      quest::summonitem(17942); #Empty Bag (for Beetle Eyes and Bones)
    }
    else {
      refuse();
    }
  }
  elsif($text=~/second test/i){
    if($faction <= 4){ #amiable or better
      quest::say("You think you are ready for the final test? To prove your worth, you will fight a cowardly Teir'Dal in hand to hand combat. You must first relinquish your basic short sword to me in order for us to begin the duel. I hope you have been honing your skills in battle, you'll need it! Once you are ready, hand me the blade and we'll begin!");
    }
    else {
      refuse();
    }
  }
}

sub EVENT_ITEM {
  # Separate checks, not elsif: someone may hand in the bag and the sword together
  if($faction <= 4 && plugin::check_handin(\%itemcount, 13887 => 1)){ #Bag of Eyes n Bones, amiable or better
    quest::say("Excellent, you have passed the first test. Take this as a small reward for your fortitude. Do you feel you are ready for the [second test]?");
    quest::summonitem(13005); #Iron Ration
    quest::summonitem(13002); #Torch
    quest::faction(270, 5);  #Indigo Brotherhood
    quest::faction(326, -1); #Emerald Warriors
    quest::faction(311, -1); #Steel Warriors
    quest::ding(); quest::exp(500);
    quest::givecash(0,4,0,0); #4sp
  }
  if($faction <= 4 && plugin::check_handin(\%itemcount, 9998 => 1)){ #Short Sword*, amiable or better
    quest::say("Those young warriors who dared to run from battle are now our fodder. They shall help us teach you that sometimes you must kill your own kind. In the center of the arena we have set a coward. Show me you can kill your own when required and bring me his head. Do not grant him mercy nor allow him to flee.");
    quest::spawn2(41098,0,0,-1218,-25,-25,256); #Teir`Dal Coward, in the middle of the arena
  }
  if($faction <= 4 && plugin::check_handin(\%itemcount, 13888 => 1)){ #Teir`Dal Head, amiable or better
    quest::say("Hah!! Well done, very entertaining duel! Here... you have earned the right to wear this blade. Let anyone whose eyes fall on it shudder in fear of the Indigo Brotherhood!!");
    quest::summonitem(10830); #Sullied Two Handed Sword
    quest::faction(270, 15); #Indigo Brotherhood
    quest::faction(326, -2); #Emerald Warriors
    quest::faction(311, -1); #Steel Warriors
    quest::ding(); quest::exp(500);
  }
  #do all other handins first with plugin, then let it do disciplines
  plugin::try_tome_handins(\%itemcount, $class, 'Warrior');
  plugin::return_items(\%itemcount);
}

sub refuse {
  quest::say("Go! Return when you have done more to serve the Indigo Brotherhood of Neriak. Fewer Leatherfoot Raiders in Nektulos and a few Leatherfoot skullcaps in the palms of Master Narex shall prove your true warrior nature and loyalty to our house.");
}
#END of FILE Zone:neriakb  ID:41029 -- Yegek_B`Larin 
