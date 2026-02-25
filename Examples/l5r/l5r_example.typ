#import "/Template/edged-esnd.typ": *

#create-system(type: "Fantasy", visual: "Genesys-Green")

#add-skill("KNOWLEDGE", "Culture", "Intellect")
#add-skill("KNOWLEDGE", "Government", "Intellect")
#add-skill("KNOWLEDGE", "Theology", "Intellect")
#add-skill("COMBAT", "Melee", "Brawn")
#add-skill("COMBAT", "Swords", "Brawn")
#add-skill("GENERAL", "Invocation", "Willpower")
#add-skill("GENERAL", "Craft", "Intellect")

#remove-skill("Knowledge") 
#remove-skill("Cool") 
#remove-skill("Melee (Heavy)") 
#remove-skill("Melee (Light)") 
#remove-skill("Arcana") 
#remove-skill("Divine") 
#remove-skill("Primal") 

#show: edged

// PC 1
#add-pc("1", Intellect: 4, Presence: 3)

#set-skill("1", (
  "Swords": 2,
  "Charm": 2,
  "Leadership": 2,
  "Negotiation": 2,
  "Athletics": 2,
  "Craft": 1,
  "Medicine": 1,
  "Operating": 1,
  "Perception": 1,
  "Streetwise": 1,
  "Government": 1,
))

#add-weapon("1", name: "Katana", skill: "Swords", range_in: "Engaged", damage: "+2", crit: 2)

#text-box(heading("Yasuki Sachiko"))

#attributes("1")

#skills_table("1")

#colbreak()

#statline(max: "24", name: "STRAIN")

#statline(current: "15", max: "45", name: "EXPERIENCE")

#table(
  columns: 1fr,
  [CRITICAL INJURIES],
  [Hamstrung (#dice("dd")): Lose free maneuver.],
  box(height: 12pt),
  box(height: 12pt),
  box(height: 12pt),
)

#table(
  columns: 1fr,
  [TALENTS],
  subheading(table.cell(fill: rgb("#004000"), [APPEAL TO HIGHER CAUSE])),
  [When arguing for a higher cause in a disagreement add #dice("bbb").],
  subheading(table.cell(fill: rgb("#004000"), [INSPIRING RHETORIC])),
  [Leadership (#dice("dd")): #symbol("s"): Ally within short range heals one strain. #symbol[a]: Additional strain.],
)

#table(
  columns: (20pt, 1fr),
  table.cell(colspan: 2)[EQUIPMENT],
  table.cell(colspan: 2,[Kimono]),
  table.cell(colspan: 2,[Light Armour (+1 Soak, Add s to Invocation checks)]),
  table.cell(colspan: 2,[Writing Set]),
  table.cell(colspan: 2,box(height: 12pt)),
  table.cell(colspan: 2,box(height: 12pt)),
  table.cell(colspan: 2,box(height: 12pt)),
  table.cell(colspan: 2,box(height: 12pt)),
)

#weapons_table("1")

#symbols-table()


