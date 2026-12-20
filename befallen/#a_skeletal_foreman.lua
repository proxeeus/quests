-- Befallen script to spawn Sir Arium Arcanum after the skeletal foreman's death

function event_death_complete(e)
  -- Sir Ariam Arcanum (36091) is no longer spawned: he only starts the later Ghostly Bridle horse quest
  -- (Bridle of Sir Ariam, Summon Horse), which the 2001 client has no spell for. Spell audit, 2026-12-20.
  -- eq.unique_spawn(36091,0,0,-43.5,-339.8,-10.9);
end