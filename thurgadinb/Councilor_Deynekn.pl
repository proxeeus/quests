sub EVENT_SAY {
	if($text=~/hail/i) {
		quest::emote("smells strongly of ale. Councilor Deynekn says, '-hic-, whoa there lad, ye startled me! I'm uhhh -hic- just tired is all. Leave me -hic- be please. I've got umm important work to do! -hic-'");
	}
}

sub EVENT_SIGNAL {
	if($signal==1) {
		quest::moveto(92,703,38,262,true);
	}
	if($signal==2) {
		quest::moveto(20,534,68,0,true);
	}
}

sub EVENT_DEATH_COMPLETE {
  quest::say("My comrades will avenge my death.");
}

