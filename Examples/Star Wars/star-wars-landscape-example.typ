#import "/Template/edged-esnd.typ": *

#create-system(type: "Star Wars")

#remove-skill("Lightsaber") 

#show: edged

#set page(
  paper: "a3",
  flipped: true,
  columns: 3,
  margin: (x: 0.8cm, y: 0.8cm),
  background: image("/Template/img/Star Wars/eotepage-landscape.jpg"),
)

// PC 1
#add-pc("1", Brawn: 5, Presence: 1)

#set-skill("1", ("Brawl": 5, "Survival": 4))

#add-weapon("1", name: "Blaster 5000", range_in: "Long", damage: "12", abilities: ("Linked 1",))

#add-weapon("1", name: "Unarmed", skill: "Brawl", damage: "+0", crit: 5)


#text-box(heading("Character Name")+"This is stuff about the character. Can also put an image here.")

#table(
  columns: (90pt, 1fr),
  [SPECIES],[dfd],
  [CAREER],[dfd],
  [SPECIALIZATION],[dfd],
)

// image

#colbreak()

#align(center, strong(text(size: 60pt, fill: rgb("#58180D"))[Character Name]))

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
  [12],[Bandages],
  table.cell(colspan: 2,[Magic 8 Ball]),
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

#colbreak()

#attributes("1")

#skills_table("1")
