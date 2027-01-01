#Bertoxxulous Initiate quest npc

sub EVENT_ITEM {
  if(plugin::check_handin(\%itemcount, 10262 => 1)) {
    quest::emote("sniffs the vial of liquid, then licks up the contents.");
    quest::summonitem(10263); #Empty infectious vial
     quest::ding(); quest::exp(100);
    my $x = $npc->GetX();
    my $y = $npc->GetY();
    my $z = $npc->GetZ();
    my $h = $npc->GetHeading();
    quest::spawn2(56148,0,0,$x,$y,$z,$h);
    plugin::return_items(\%itemcount); # anything given along with the vial
    quest::depop_withtimer(); # keeps the female rat's spawn point; depop() would switch it off
  }
  else {
    plugin::return_items(\%itemcount);
  }
}
