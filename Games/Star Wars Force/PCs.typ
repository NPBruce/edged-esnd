#import "/Template/edged-esnd.typ": *

#create-system(type: "Star Wars")

#remove-skill("Cool") 

#show: edged

// PC 1
#add-pc("1", Brawn: 4, Presence: 1)

#set-skill("1", ("Brawl": 5, "Survival": 4))


// Training Lightsaber
// Ancient Sword

#add-weapon("1", name: "Training Stick", crit: 5, skill: "Lightsaber", range_in: "Engaged", damage: "+1", abilities: ("Accurate 1, Disorient 1, Stun Damage",))


#text-box(heading("Character Name")+"This is stuff about the character. Can also put an image here.")

// image

#attributes("1")

#skills_table("1")

#colbreak()

#sw-defence(soak: "5", melee: "0", ranged: "0", strain-threshold: "12", wounds-threshold: "12", strain: "0", wounds: "0")

#table(
  columns: (110pt, 1fr),
  [#text(size: 16pt, [Force Rating])],[#text(size: 16pt, [1])],
  [#text(size: 16pt, [Skill Points])],[#text(size: 16pt, [6])],
  [#text(size: 16pt, [Force Points])],[#text(size: 16pt, [4])],
)

#table(
  columns: 1fr,
  [CRITICAL INJURIES],
  box(height: 18pt),
  box(height: 18pt),
  box(height: 18pt),
)

#weapons_table("1")

#table(
  columns: (20pt, 1fr),
  table.cell(colspan: 2)[EQUIPMENT],
  [1],[Stimpack],
  table.cell(colspan: 2,[Heavy clothes (+1 soak)]),
  table.cell(colspan: 2,box(height: 18pt)),
  table.cell(colspan: 2,box(height: 18pt)),
  table.cell(colspan: 2,box(height: 18pt)),
  table.cell(colspan: 2,box(height: 18pt)),
)


#table(
  columns: (80pt, 1fr),
  table.cell(colspan: 2,[TALENTS AND ABILITIES]),
  [Name],[#dice("dd"): Do stuff with this talent, spend #symbol[aa] for other stuff like #dice("bb").],
)


#symbols-table()
