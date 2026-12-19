-- Charlotte (56108), Jogl Doobraugh's clockwork spider. Jogl signals 1 when hailed.
function event_signal(e)
	if(e.signal == 1) then
		e.self:Emote("Beep.. Beep.. Beep.."); -- wiki: Series_C_Black_Boxes
	end
end
