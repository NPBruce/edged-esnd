// If package in installed can use "@local/edged-esnd:0.1.0": *
#import "/Template/edged-esnd.typ": *

// Parameters:
// type: System to use, defines skill list and default dice and visual. Options:
//  * "Star Wars"
//  * "Steampunk"
//  * "Weird War"
//  * "Modern Day"
//  * "Fantasy"
//  * "Science Fiction"
//  * "Space Opera"
// dice: Set to change dice types. Options:
//  * "Star Wars"
//  * "Genesys"
//* visual: Set to change visual type. Options:
//  * "Star Wars"
//  * "Genesys"
//  * "Genesys-Green"
#create-system(type: "Star Wars")

// Skill to add
// category: category for skill table
// skill: name of skill
// attribute: "Brawn", "Agility", "Intellect", "Cunning", "Willpower" or "Presence"
// id: if specified only add to this PC

// Skill to remove
// skill: name of skill
// id: if specified only remove from this PC
#remove-skill("Lightsaber") 

// Apply template formatting
#show: edged

#set page(
  paper: "a3",
  flipped: true,
  columns: 3,
  margin: (x: 0.8cm, y: 0.8cm),
  background: image("/Template/img/Star Wars/eotepage-landscape.jpg"),
)

// Add data for player character
// create-system must be called first
// id: unique id must be specified for the pc
// attributes: Dictionary of PC attributes, default 2
#add-pc("1", Brawn: 3, Intellect: 3, Willpower: 3)

// Set a skill to a rank
// pc-id: string identifying PC
// skills: Dictionary of skill name as rank as integer
#set-skill("1", (
  "Melee": 2,
  "Coercion": 1,
  "Astrogation": 1,
  "Cool": 1,
  "Computers": 1,
  "Discipline": 1,
  "Mechanics": 2,
  "Medicine": 1,
  "Resilience": 1,
  "Education": 1))

// Weapon to add, used for weapon table
// id: id of PC to add weapon
// name: name of weapon
// skill: skill name for dice, ommit for custom
// range: range to display
// damage: string of damage to display, default "+0"
// crit: int of crit rating
// abilities: array of content
// extra-dice: string of dice symbols to add to dice pool
#add-weapon("1", name: "Thermal Cutter", skill: "Melee", range_in: "Engaged", crit: 4, damage: "4", extra-dice: "s", abilities: ("Inaccurate 1", "Burn 1"))

#add-weapon("1", name: "Unarmed", skill: "Brawl", damage: "+0", crit: 5)

#table(
  columns: (90pt, 1fr),
  table.cell(colspan: 2, [Dilapidation Prevention Officer Jame Pellian]),
  [SPECIES],[Human],
  [CAREER],[Technician],
  [SPECIALIZATION],[Mechanic],
)

// Theme styled text box
#text-box("Officer Jame enjoys the company of machines more than people, who they struggle to fully trust. They consider their role in the Great Work to be keeping all equipment operational in the face of dwindling supplies.")

#align(center)[#image-box(image("example-pc.jpg", width: 280pt))]

// image

// Create a reference table of dice and symbols
#symbols-table()

#colbreak()

#align(center, strong(text(size: 60pt, fill: rgb("#58180D"))[Officer Jame]))

#sw-defence(soak: "3", wounds-threshold: "13", strain-threshold: "13")

#table(
  columns: 1fr,
  [CRITICAL INJURIES],
  box(height: 18pt),
  box(height: 18pt),
  box(height: 18pt),
)

// Create a table of weapons for a specific PC
#weapons_table("1")

#table(
  columns: (70pt, 1fr),
  table.cell(colspan: 2)[EQUIPMENT],
  [Comlink],[Allows communication between other characters with comlinks.],
  [2 Stimpacks],[Use a maneuver to heal 5 wounds to a living creature. Consumed on Use.],
  [100 Republic Credits],[Money with which to buy equipment, information or cooperation.],
  table.cell(colspan: 2,box(height: 18pt)),
  table.cell(colspan: 2,box(height: 18pt)),
  table.cell(colspan: 2,box(height: 18pt)),
  table.cell(colspan: 2,box(height: 18pt)),
)

// symbol
//This function will convert all matching letters in text to the associated symbol:
// Advantage: a
// Despair: d
// Failure: f
// Threat: h
// Solid Square: j
// Solid Diamond: k
// Solid Hexagon: l
// Success: s
// Triumph: t
// Combat Rating: c
// General Rating: g
// Social Rating: p
// Dark Side: z
// Force Point (Dark): z
// Force Point (Any): Y
// Force Point (Light): Z

// dice
//This function will convert all matching letters in text to the associated dice symbol:
// Challenge (red): c, r
// Difficulty (purple): d, p
// Setback (black): s
// Proficiency (yellow): y
// Ability (green): g, a
// Boost (blue): b
// Force (white): w, f

#table(
  columns: (80pt, 1fr),
  table.cell(colspan: 2,[TALENTS AND ABILITIES]),
  [Contraption],[Once per session, take a Contraption action, make a Hard (#dice("ddd")) Mechanics check to fashion a device to solve the current problem using just the tools and parts on hand.],
)

#colbreak()

// Draw attribute block of specified PC
#attributes("1")

// Draw table of PC skills
#skills_table("1")

///Create a visual with space for soak, defences and another stat.
// Parameters:
// soak: Soak value, default "0".
// melee: Melee defense value, default "0".
// ranged: Ranged defense value, default "0".
// statline: Current stat value, default "0".
// statline_name: name for stat, default "EXPERIENCE".
//#defence(soak: "2", statline: "15")

// skill-dice(int, int)
// This function will return dice symbols for the skill check given attribute and skill rank numbers as paraters.
