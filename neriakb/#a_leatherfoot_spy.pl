##a_leatherfoot_spy.pl
#Part of Innoruuk Disciple

sub EVENT_SPAWN{
	quest::settimer("depop", 3600);
}

sub EVENT_AGGRO{
	quest::say("I have been discovered!!! You will never stop us from reclaiming the Nektulos for Karana, $name!!");
}

sub EVENT_TIMER{
	if ($timer eq "depop"){
		quest::stoptimer("depop");
		quest::depop();
	}
}
