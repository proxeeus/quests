#Noxhil_V-Sek.pl
#Fire Beetle Eyes/Mammoth Tusks (Kerran Fire Beetle Eyes)
#The second quest follows the wiki since 2026-12-31: a chest of Kerra Isle beetle eyes and one mammoth tusk. The two eye boxes
#are the same item, as the original of the second one isn't in the database, so either box works for either quest.
#The note below is older and describes the two-tusk version that was here before:
#There is alot of confusion about the fire beetle eyes/kerran fire beetle eyes.
#It is my thought that people are mixing the two quests up, and imagining a
#third quest, when really there are just two.  It's not possible to turn
#in 5 items to a quest giver at once, the person who said 4 beetle eyes
#and 1 mammoth tusk was making it up.  I don't know why.  The turn ins
#are a combined box of fire beetle eyes (either sort of beetle eye works)
#for the first quest and 2 mammoth tusks (called bull elephant tusks in the
#dialog, but a well known never fixed screw up on VI's part) for the second.
#I did this quest on live numerous times, though it has been years.  It was
#excellent xp for a new character. -Kilelen

sub EVENT_SAY { 
	if($text=~/Hail/i){
		quest::say("Greetings, $name!  We of the Dead are proud to have you among us.  Your lineage is well known.  Still, you must learn to claw your way to the upper echelon.  There are many [menial tasks] to be performed before you can truly be inducted as a member.");
	}
	if($text=~/menial tasks/i){
		quest::say("You cannot avoid the toil of peons. We have all spent our time in the lower ranks. There are duties such as [collecting beetle eyes] or [courier duties].");
	}
	if($text=~/courier duties/i){ #Messages For Neriak, goes on with Kizdean Gix in commons
		if($faction <= 4){ #amiable or better
			quest::say("We require you to retrieve messages from our nearby agents. Periodically, you are required to contact the agent and ask if he has any [messages for Neriak]. If he does, you will return all correspondence to the designated party. Presently, we have enough runners. Here. You may see the list.");
			quest::summonitem(18890);#Sealed List
		}
		else {
			quest::say("How dare you enter my presence?!  In the name of the Dead I should strike you down!");
		}
	}
	if($text=~/collecting beetle eyes/i){
		if($faction <= 4){ #amiable or better
			quest::say("Take this chest.  It has been fitted with a mold designed to hold ten beetle eyes.  We require them for further experiments.  Do not return until you fill the chest.");
			quest::summonitem(17930);#Empty Box
		}
		else {
			quest::say("How dare you enter my presence?!  In the name of the Dead I should strike you down!");
		}
	}
	if($text=~/other components/i){
		quest::say("Take this chest.  This one must be filled with Kerra Isle Beetle eyes.  Before you return the filled chest to me, be sure to also return with a wooly mammoth tusk.  Be quick about it....");
		quest::summonitem(17932);#Empty Chest, holds four eyes (recipe in audit/sql/neriakc_quest_fixes.sql)
	}
}
sub EVENT_ITEM {
	if(plugin::check_handin(\%itemcount, 10124 => 1, 13389 => 1)){#Mammoth Tusks, chest of Kerra Isle eyes; before the box alone
		quest::say("Excellent work, young one!  You are sure to be an asset to our faction.  Let us see if we can help you on your journey to power.  I believe this can be of assistance to a young necromancer of the Dead.");
		quest::faction(239, 5); #The Dead
		quest::faction(303, 5); #Queen Cristanos Thex
		quest::faction(278,-10); #King Naythox Thex
		quest::faction(275,-10); #Keepers of Art
		quest::faction(245,-10); #Eldritch Collective
		quest::faction(1522,-10); #Primordial Malice
		quest::exp(17150);#5% level 8 experience, comments on alla's suggest the reward is this much.
		#Lesser summon corpse was not in the game when I played, and not one of the rewards. -Kilelen
		#It is a later spell the 2001 client doesn't have, so it is out of the list again (spell audit, 2026-12-20).
		quest::summonitem(quest::ChooseRandom(15035, 15362, 15445, 15355));#Random level 12 Necromancer spell (Bind Affinity, Convoke Shadow, Lifedraw, Engulfing Darkness)
	}
	elsif(plugin::check_handin(\%itemcount, 13389 => 1)){#Box of Beetle Eyes
		quest::say("Fantastic work, my child! We shall store these for further experiments. Take this as extra payment for a fine job. You have done so well I believe you can assist in obtaining two [other components].");
		quest::faction(239, 5); #The Dead
		quest::faction(303, 5); #Queen Cristanos Thex
		quest::faction(278,-10); #King Naythox Thex
		quest::faction(275,-10); #Keepers of Art
		quest::faction(245,-10); #Eldritch Collective
		quest::faction(1522,-10); #Primordial Malice
		quest::exp(17150);#5% level 8 experience, comments on alla's suggest the reward is this much.
		quest::givecash(0,16,0,0);#16 silver
		quest::summonitem(quest::ChooseRandom(13021, 13022));#Neriak Necter or Rotgrub Rye
	}
	elsif($itemcount{10124}){#a tusk without the chest
		quest::say("I was expecting a mammoth tusk and the combined beetle eye box!");
	}
  plugin::return_items(\%itemcount);
}#END of FILE Zone:neriakc  ID:42042 -- Noxhil_V`Sek 
