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
#add-pc("1", Brawn: 5, Presence: 1)

// Set a skill to a rank
// pc-id: string identifying PC
// skills: Dictionary of skill name as rank as integer
#set-skill("1", ("Brawl": 5, "Survival": 4))

// Weapon to add, used for weapon table
// id: id of PC to add weapon
// name: name of weapon
// skill: skill name for dice, ommit for custom
// range: range to display
// damage: string of damage to display, default "+0"
// crit: int of crit rating
// abilities: array of content
// extra-dice: string of dice symbols to add to dice pool
#add-weapon("1", name: "Blaster 5000", range_in: "Long", damage: "12", abilities: ("Linked 1",))

#add-weapon("1", name: "Unarmed", skill: "Brawl", damage: "+0", crit: 5)

// Theme styled text box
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

// Create a table of weapons for a specific PC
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
  [Name],[#dice("dd"): Do stuff with this talent, spend #symbol[aa] for other stuff like #dice("bb").],
)

// Create a reference table of dice and symbols
#symbols-table()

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
