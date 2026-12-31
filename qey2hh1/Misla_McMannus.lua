function event_say(e)
	if(e.message:findi("hail")) then
		e.self:Say("Hello. You look a mite scrawny. You should purchase some fishcakes. They will add muscle to your frame.");
	elseif(e.message:findi("lion meat")) then
		e.self:Say("Very well, then. Here you go. Be sure to deliver this to Teria O'Danos. She will be one of the first people you meet in Halas.");
		e.other:SummonItem(13961); -- Lion Meat Shipment
	end
end

-- END of FILE Zone:qey2hh1  ID:3563 -- Misla_McMannus 