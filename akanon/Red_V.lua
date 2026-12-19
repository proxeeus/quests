function event_death_complete(e)
	e.self:Say("Unit will cease to function. All remaining parts of Red 5 blackbox live on. Red 5 blackbox incomplete.");
end

function event_combat(e)
    if(e.joined == true) then
      e.self:Say("Click... Inferior being. Red 5 shall exterminate.");
    end
  end
  