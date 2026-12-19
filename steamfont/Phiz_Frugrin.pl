sub EVENT_SAY { 
if($text=~/Hail/i){
quest::say("Hello my friend. Good to meet you."); }
if($text=~/lens/i){ # Telescope Lenses: Zenita D`Rin stole it (EverQuest.chm, Telescope Lens page)
quest::say("Oh my. I have bad news. It was stolen by a dark elf rogue. She fled very quickly. My little legs could not keep up. Here. She dropped this. You must find her. Get it back. We have very few Lenses.");
quest::summonitem(18867); } # Filthy Towel (Chops N Hops)
}
#END of FILE Zone:steamfont  ID:56123 -- Phiz_Frugrin 

