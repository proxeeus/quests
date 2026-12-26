#############
#Erudin Cures
#Author: RealityIncarnate
#NPC: Cipse Tospyr
#Zone: erudnext
#############

sub EVENT_SAY {
  if ($text=~/Hail/i) {
    quest::say("Hello, $name. I welcome you to the Temple of Divine Light. I am the resident healer. If you should ever require the power of Quellious to [bind wounds], [cure disease] or [cure poison], speak with me and I shall help you.");
  }

  if($text=~/bind wounds/i) {
    quest::say("I shall be pleased to help you with your wounds. The Temple of Divine Light requires a tribute of four gold before I may perform the service.");
  }

  if($text=~/cure disease/i) {
    quest::say("Your malady will be nothing more than a memory, but before that can be, we ask that a donation of two gold coins be offered.");
  }

  if($text=~/cure poison/i) {
    quest::say("You must pay the tribute of three gold before I cast the toxin from your body.");
  }
}

sub EVENT_ITEM {
  # donation in gold => spell: Cure Disease, Cure Poison, Healing
  my %service = (2 => 213, 3 => 203, 4 => 12);

  # items go back before any coin: return_items does nothing right after givecash
  plugin::return_items(\%itemcount);

  if ($platinum == 0 && $silver == 0 && $copper == 0 && $service{$gold + 0}) {
    $npc->CastSpell($service{$gold + 0}, $userid);
  }
  elsif ($platinum > 0 || $gold > 0 || $silver > 0 || $copper > 0) {
    quest::say("We don't offer any services at that price");
    quest::givecash($copper, $silver, $gold, $platinum);
  }
}

#END of FILE Zone:erudnext