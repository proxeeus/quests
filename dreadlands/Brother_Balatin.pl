#Brother Balatin is for both the monk epic and the iksar-centric Whistling Fists. The monk epic work for this quest file has been done by Senzo, with the later Whistling Fists additions by Jim Mills.

sub EVENT_SAY {
 if($text=~/hail/i){
  # ROTWF [Part 1]
  quest::me("Brother Balatin turns toward you. A transparent human face materalizes upon the skull. As he speaks the smells of rotted rat corpses rushes into your face. You must fight the urge to vomit.");
  quest::say("What discipline do you [follow]?");
 }
 elsif($text=~/lost circle/i){
  # ROTWF [Part 2]
  quest::say("Then we are one. The rebirth of our Circle shall start with you. I have waited decades for your arrival. Seek the living brothers within Tunaria. When you have earned your garb, you will be [ready for the true drape].");
 }
 elsif($text=~/true drape/i){
  # ROTWF [Part 3]
  quest::say("Seek the broken flute of our master, taken from us by the Iksar twins of Vistrei. To me they will come along with your robe and to you will come the dawning of the new brotherhood.");
 }
}

sub EVENT_ITEM {
 #Handin: A Metal Pipe (12979) & A Metal Pipe (12980) & Robe of the Lost Circle (12256)
 if(plugin::check_handin(\%itemcount, 12979 => 1, 12980 => 1, 12256 => 1)){
  # ROTWF [Part 4][End]
  quest::say("May you have the correct items or lost forever will be all.");
  quest::say("May you have the correct items or lost forever will be all.");
  quest::emote("holds his arms out and a fine robe materializes before your eyes. You grab it just in time to see the skeleton fade from existence.");
  #Summon: Robe of the Whistling Fist (12970)
  quest::summonitem(12970);
  quest::faction(264,20);
  quest::faction(268,20);
  quest::faction(444,-20);
  quest::ding();
  quest::exp(2500);
  quest::depop_withtimer();
 }
 plugin::return_items(\%itemcount); 
}

#Quest: The Robe of the Whistling Fist (Submitted By: Senzo)
