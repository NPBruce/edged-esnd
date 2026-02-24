#import "/Template/edged-esnd.typ": *

#create-system(type: "Modern Day")

#add-skill("KNOWLEDGE", "Academics", "Intellect")
#add-skill("KNOWLEDGE", "Alien Cultures", "Intellect")
#add-skill("KNOWLEDGE", "Alien Technology", "Intellect")
#add-skill("COMBAT", "Ranged", "Brawn")
#add-skill("GENERAL", "Invocation", "Willpower")

#remove-skill("Knowledge") 
#remove-skill("Cool")
#remove-skill("Piloting") 
#remove-skill("Ranged (Heavy)") 
#remove-skill("Ranged (Light)") 


#show: edged

// PC 1
#add-pc("1",
  Cunning: 4,
  Willpower: 1,
  Presence: 3,
)

#set-skill("1", (
  "Charm": 1,
  "Deception": 1,
  "Athletics": 1,
  "Stealth": 1,
  "Streetwise": 1,
  "Alien Cultures": 1,
))


#text-box(heading("Klevin")+"Attractive artist from Collingwood with a talent for larceny!")

#attributes("1")

#defence(soak: "2", statline: "15")

#statline(current: "3", max: "12", name: "WOUNDS")

#statline(max: "11", name: "STRAIN")

#skills_table("1")

#colbreak()

#table(
  columns: 1fr,
  [TALENTS],
  subheading([ARTISTIC APPRAISAL]),
  [#dice("dd"): Do stuff with this talent, spend #symbol[aa] for other stuff like #dice("bb"). #symbol("z ZY  g c pZY"): Force ability],
)

#table(
  columns: 1fr,
  [CRITICAL INJURIES],
  [Compromised (#dice("dd")): Add #dice("p") to all skill checks.],
  box(height: 12pt),
  box(height: 12pt),
  box(height: 12pt),
)

#table(
  columns: (20pt, 1fr),
  table.cell(colspan: 2)[EQUIPMENT],
  [12],[Bandages],
  table.cell(colspan: 2,[Magic 8 Ball]),
  table.cell(colspan: 2,box(height: 12pt)),
  table.cell(colspan: 2,box(height: 12pt)),
  table.cell(colspan: 2,box(height: 12pt)),
  table.cell(colspan: 2,box(height: 12pt)),
)


#symbols-table()
