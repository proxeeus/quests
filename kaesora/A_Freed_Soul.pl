# on live it is a fire based aoe on death reported to be around 552 pts damage
# exact spell is not specified. using Firebomb, fire based aoe - max damage 499

sub EVENT_DEATH {
  # Firebomb is 6043 on the server, past the Trilogy client's last spdat.eff record (2999);
  # eqemu-docker's patched spdat.eff and spells_new carry the same spell as 2081 (tools/spdat COPIES).
  quest::selfcast(2081);
}

# EOF zone: kaesora ID: 88093 npc: A_Freed_Soul

