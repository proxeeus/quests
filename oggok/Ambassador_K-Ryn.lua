-- Ambassador_K`Ryn (49092), Teir`Dal Courier: Seloxia Punox's letter for his report. Text from the wiki, 250 exp from P2002.
-- The wiki says he also gives "some change": 4 silver is the user's choice.

function event_trade(e)
	local item_lib = require("items");
	if(item_lib.check_turn_in(e.trade, {item1 = 18842})) then -- Sealed Letter (Letter To Krynn)
		e.self:Say("Another young warrior. I pray you shall not meet the fate of the last twelve. Here then. Take this report to Mistress Seloxia at once. And stay clear of the froglok lair called Gukk.");
		e.other:QuestReward(e.self,0,4,0,0,18843,250); -- Sealed Letter (Letter To Seloxia)
	end
	item_lib.return_items(e.self, e.other, e.trade)
end
