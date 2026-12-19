-- Kozyn Gigglephizz (akanon): Tinmizer's Fabulous Compactor (wiki:Tinmizer's_Fabulous_Compactor_(Quest)).
-- The compactor is a random Scrap Metal reward from Sanfyrd Featherhead; Kozyn takes it for Lapis Lazuli.
-- Dialogue: EverQuest.chm (Quests/Ak'Anon/NPC/Kozyn_Gigglephizz.htm); the 'where' and 'clockwork dragon'
-- lines are not in it and come from the wiki. Hand-in emote and line: Allakhazam quest 605.
-- No source shows experience or faction for the hand-in, so it gives only the gem.

function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Emote("bows politely. 'Greetings my friend. Have you come to turn in one of those malfunctioned containers called, [Tinmizer]'s [Fabulous Compactor]? I shall gladly exchange it for a few nice gems.'");
	elseif(e.message:findi("where") and e.message:findi("tinmizer")) then
		e.self:Emote("shakes his head in sorrow. 'Alas, for tinkering defective merchandise, he was exiled from Ak'Anon. First, the [clockwork dragon] and now the [Fabulous Compactor]. What could be next? No one has seen nor heard of him since. Probably ended up as a feast for the ogres.'");
	elseif(e.message:findi("compactor")) then
		e.self:Emote("looks sternly at you. 'The compactor is a defective piece of junk. Crafted by the clumsy hands of [Tinmizer]. My work shall be done as soon as I exchange all the compactors for precious gems. We take a loss here, you know!!?'");
	elseif(e.message:findi("t%.?b%.?i")) then
		e.self:Emote("lowers his voice and leans closer to your ear. 'Ssshhh. This is against regulations, but you look like you could keep a secret. T.B.I. stands for the Tinkerers Bureau of Investigation. We are a clandestine organization working strictly with King Ak'Anon. We handle all tinkering glitches, if you know what I mean.'");
	elseif(e.message:findi("tinmizer")) then
		e.self:Emote("chortles with glee. 'Ho, ho, ho!! Oh my. Tinmizer was a bit of a goof when it came to tinkering. I am from the [T.B.I.] and I was sent to clean up the mess he made. He was tinkering defective containers and selling them. We exiled him and destroyed all his containers. Now we hear the scrapman found some and was using them as a reward for deeds. We have warned him.'");
	elseif(e.message:findi("clockwork dragon")) then
		e.self:Emote("shakes in fear. 'Oh!! I have seen it. A thousand feet tall and smells of burning oil. It was tinkered by [Tinmizer]. Yep, that's it all righty. Tinkered by the loon. He started out just making a clock, a GIANT ONE!! It was in the form of a wurm. He called it [Big Bynn], you know, after his familiar named Bynn. And then... then it escaped. Yeah.. That's it.'");
	end
end

function event_trade(e)
	local item_lib = require("items");
	if(item_lib.check_turn_in(e.trade, {item1 = 17980})) then -- Tinmizer's Fabulous Compactor
		e.self:Emote("snatches the container from you before you can even let go of it.");
		e.self:Say("Yes, yes! And here is your exchange! Now, please go and tell all who have the compactors to bring them to me for an exchange. Pleasure to serve you.");
		e.other:SummonItem(10016); -- Lapis Lazuli
		e.other:Ding();
	end
	item_lib.return_items(e.self, e.other, e.trade)
end
