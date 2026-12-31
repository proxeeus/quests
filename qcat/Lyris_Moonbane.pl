sub EVENT_SAY { #Tunic of Ridossan Quest (Paineel)
	if($text=~/assignment/i) {
		quest::say("We have just the thing for your friends back home. It will take some doing, but the pay off will be lovely indeed. In that jar you must combine 4 substances. You'll need two portions of a [goblin source], one portion of [green river sludge], and one [portion of an experimental nature] that an agent of ours is working on. Bring the mixture back to me and we'll speak again.");
	}
	elsif($text=~/goblin source/i) {
		quest::say("The goblins of Antonica are known for their filthy habits and unclean practices. They often carry a menagerie of diseases and conditions. A more concentrated form of this aspect of goblin life cannot be found anywhere else but in the sewers of their citadel in the Serpent Spine. They must have workers who maintain the sewers. Find them and find the substance.");
	}
	elsif($text=~/river sludge/i) {
		quest::say("The ogres of Oggok don't spend much time on sanitation, so naturally their kind harbors many diseases. This is easily apparent in the river that runs near their city, Greenblood. Down at the very bottom of the river is where the ancient plagues have come to rest and hibernate. Once the sludge is mixed in with the other substances, those glorious blessings of Bertoxxulous will most assuredly awaken.");
	}
	elsif($text=~/experimental nature/i) {
		quest::say("We have an agent studying in Freeport. Well, she actually isn't in Freeport proper but rather under it, in the sewers. Her name is Driana Poxsbourne. When you find her, tell her I have sent you for the substance. She will most likely have a task for you to complete before she can give you the fourth portion. Obey her.");
	}
	elsif($text=~/deliver/i) {
		quest::say("You'll need to find the source of the kobold water supply and pour the substance into it. Once you do that, the disease will infest whatever living organisms it comes in contact with so do yourself a favor and leave the area quickly. You can then take the empty jar to your master for your reward.");
	}
}

sub EVENT_ITEM {
	if(plugin::check_handin(\%itemcount, 18721 => 1)) { #Blood Stained Note
		quest::say("So, you wish to to walk with the dead, eh? The army of the Plaguebringer is quietly amassing its diseased soldiers in the shadows and sewers of Norrath. Go to Brother Bruax. He will turn you into something useful, I hope.");
		quest::summonitem(13552); #Dark Stained Purple Robe*
		quest::ding();
		quest::faction(221,100); #Bloodsabers
		quest::faction(262,-15); #Guards of Qeynos
		quest::faction(296,10); #Opal Dark Briar
		quest::faction(341,-25); #Priest of Life
		quest::faction(230,5); #Corrupt Qeynos Guards
		quest::exp(100);
	}
	elsif(plugin::check_handin(\%itemcount, 1792 => 1)) { #Heavy Locked Chest
		quest::emote("examines the lock on the chest and pulls a black key from a pouch at her hip. The lock clicks open. Her eyes widen as she carefully opens the chest, revealing a pile of platinum coins and a small note. After admiring the coins she takes the note and reads it. The necromancer glances up, then at her spectral pet who then hands you a glass jar.");
		quest::say("Are you ready for your first [assignment], $race?");
		quest::summonitem(17060); #Thick Glass Jar
		quest::exp(1000);
	}
	elsif(plugin::check_handin(\%itemcount, 1795 => 1)) { #Sealed Jar
		quest::emote("takes the jar containing the disgusting and deadly substance, and her eyes light up with childish glee. From her pouch she removes a gob of putty and a gem carved into the likeness of a flying insect. After sticking the putty to the lid of the jar, she mashes the carved gem into the putty and hands the jar back to you.");
		quest::say("This is the Harbinger of Bertoxxulous. When the gem is brought near the kobold lair it will enchant the substance. You must then [deliver] the substance.");
		quest::summonitem(1799); #Harbinger of Bertoxxulous
	}
	plugin::return_items(\%itemcount);
}
