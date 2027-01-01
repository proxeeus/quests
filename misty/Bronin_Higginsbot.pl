##Bronin Higginsbot, Misty Thicket, Avenger Battle Axe quest
##Quest by Aeolwind
    sub EVENT_SAY
    {
       if($text=~/Hail/i)
       {
          quest::say("Hello.  It is dangerous out in the woods.  You should go to Rivervale.  It's at the end of the path.  You will find good times there.  Travel safely, my friend!");
       }
       if($text=~/emerald shard/i)
       {
          quest::say("Searching for that blasted emerald shard, are you?  That thing has done nothing but bring me bad luck!!  I would gladly give it to you if you would do a [small favor] for me.");
       }
       if($text=~/small favor/i)
       {
          if ($faction =>4)
          {
             quest::say("I have been tracked here by a bounty hunter named Slaythe.  I have heard reports of his presence beyond the Great Wall.  Please seek him out and bring me some board part of his as proof of his passing.  Do this and the emerald shard is yours.");
             quest::spawn2(33146,0,0,77.7,1026.9,13.5,258.6);
          }
          else
          {
             quest::say("You are no ally of the Rivervale Deeppockets!! Leave at once!!!");
          }
       }
       if($text=~/second piece/i)
       {
          quest::say("The second emerald shard was hidden in the forest near Kelethin.  I have heard one of the local guilds have found it and now call it the Gem of Tunare.  You will have to ask around in Kelethin about it.  Good luck.");
       }
    }

    sub EVENT_ITEM
    {
    # Bloody Shank ID:13110, from Captain Boshinko in High Keep (wiki The_Bloody_Shank): he attacks and his corpse has the head
      if(plugin::check_handin(\%itemcount, 13110 => 1))
      {
         quest::say("So Slaythe finally found a lackey. Let us see an end to this.");
         quest::addloot(13111, 1); # Halfling Head (Bronin's Head)
         quest::attack($name);
      }
    # Check for A Froglok Leg ID:12192
      if(plugin::check_handin(\%itemcount, 12192 => 1))
      {
       if($faction => 4){
                quest::say("So I see you have defeated Slaythe.  I shall sleep much better now that he is gone.  I placed the Emerald Shard in one of the Highkeep Strongboxes in Highpass.  Give the Bank Clerk this key.  There is a [second piece of the gem] which I hid near Kelethin.  You will need it to complete the gem.  I hope it brings you better luck than I.");
       quest::faction(241, 3); #deeppockets
       quest::faction(292, -3); #merchants of rivervale
       quest::faction(329, 2); #Carson McCabe
       quest::faction(223, 2); #Circle of Unseen Hands
       quest::faction(336, 2); #Coalition of Tradefolk Underground
                 quest::ding(); quest::exp(2000);
                quest::summonitem(12193); # H.K. 106, the strongbox key: Assistant Kiolna in High Keep gives the shard 13323 and the coin
       }
       else
        {
          quest::say("You are no ally of the Rivervale Deeppockets!! Leave at once!!!");
        }
      }
      plugin::return_items(\%itemcount);
    }

    sub EVENT_COMBAT
    {
       if($combat_state == 1)
       {
          quest::say("Where is my trusty bodyguard?");
       }
    }

