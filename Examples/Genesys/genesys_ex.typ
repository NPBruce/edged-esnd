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
#create-system(type: "Modern Day")

// Skill to add
// category: category for skill table
// skill: name of skill
// attribute: "Brawn", "Agility", "Intellect", "Cunning", "Willpower" or "Presence"
// id: if specified only add to this PC
#add-skill("Knowledge", "Academics", "Intellect")
#add-skill("Knowledge", "Alien Cultures", "Intellect")
#add-skill("Knowledge", "Alien Technology", "Intellect")
#add-skill("Combat", "Ranged", "Brawn")
#add-skill("General", "Invocation", "Willpower")

// Skill to remove
// skill: name of skill
// id: if specified only remove from this PC
#remove-skill("Knowledge") 
#remove-skill("Cool")
#remove-skill("Piloting") 
#remove-skill("Ranged (Heavy)") 
#remove-skill("Ranged (Light)") 

// Apply template formatting
#show: edged

// Add data for player character
// create-system must be called first
// id: unique id must be specified for the pc
// attributes: Dictionary of PC attributes, default 2
#add-pc("1",
  Cunning: 4,
  Willpower: 1,
  Presence: 3,
)

// Set a skill to a rank
// pc-id: string identifying PC
// skills: Dictionary of skill name as rank as integer
#set-skill("1", (
  "Charm": 1,
  "Deception": 1,
  "Athletics": 1,
  "Stealth": 1,
  "Streetwise": 1,
  "Alien Cultures": 1,
))

// Weapon to add, used for weapon table
// id: id of PC to add weapon
// name: name of weapon
// skill: skill name for dice, ommit for custom
// range: range to display
// damage: string of damage to display, default "+0"
// crit: int of crit rating
// abilities: array of content
// extra-dice: string of dice symbols to add to dice pool
#add-weapon("1", name: "Baseball Bat", skill: "Melee", range_in: "Engaged", damage: "+2", crit: 4, abilities: ("Inaccurate 1",), extra-dice: "s")

// Theme styled text box
#side-bar(heading: "Klevin", "Attractive artist from Collingwood with a talent for larceny!")

// Draw attribute block of specified PC
#attributes("1")

///Create a visual with space for soak, defences and another stat.
// Parameters:
// soak: Soak value, default "0".
// melee: Melee defense value, default "0".
// ranged: Ranged defense value, default "0".
// statline: Current stat value, default "0".
// statline_name: name for stat, default "EXPERIENCE".
#defence(soak: "2", statline: "15")

//Create a large area for a stat to be written in.
//Parameters:
// current: value to put in line, default "".
// name: name to put on image, default "".
// max: If set will add a section for a maximum value and add this text.
#statline(current: "3", max: "12", name: "Wounds")

#statline(max: "11", name: "Strain")

// Draw table of PC skills
#skills_table("1")

#colbreak()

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
  columns: 1fr,
  [Talents],
  subheading([Aristic Appraisal]),
  [#dice("dd"): Do stuff with this talent, spend #symbol[aa] for other stuff like #dice("bb").],
)

#table(
  columns: 1fr,
  [Critical Injuries],
  [Compromised (#dice("dd")): Add #dice("p") to all skill checks.],
  box(height: 12pt),
  box(height: 12pt),
  box(height: 12pt),
)

#table(
  columns: (20pt, 1fr),
  table.cell(colspan: 2)[Equipment],
  [12],[Bandages],
  table.cell(colspan: 2,[Magic 8 Ball]),
  table.cell(colspan: 2,box(height: 12pt)),
  table.cell(colspan: 2,box(height: 12pt)),
  table.cell(colspan: 2,box(height: 12pt)),
  table.cell(colspan: 2,box(height: 12pt)),
)

// Create a table of weapons for a specific PC
#weapons_table("1")

// Create a reference table of dice and symbols
#symbols-table()

// skill-dice(int, int)
// This function will return dice symbols for the skill check given attribute and skill rank numbers as paraters.
= #lorem(1)

#lorem(50)

== #lorem(2)

#lorem(50)

=== #lorem(3)

#lorem(50)

==== #lorem(4)

#lorem(50)

===== #lorem(5)

#lorem(50)

====== #lorem(6)

#lorem(50)

#example(heading: lorem(3), lorem(50))

#example(lorem(50))

#read-aloud(heading: lorem(3), lorem(50))

#read-aloud(lorem(50))

#disclaimer(heading: lorem(3), lorem(50))

#disclaimer(lorem(50))

#side-bar(heading: lorem(3), lorem(50))

#side-bar(lorem(50))

#secondary-side-bar(heading: lorem(3), lorem(50))

#secondary-side-bar(lorem(50))

- #lorem(10)
- #lorem(10)
- #lorem(10)
- #lorem(10)

+ #lorem(10)
+ #lorem(10)
+ #lorem(10)
+ #lorem(10)

#table-heading("This is a table", 
  table(
    columns: 1fr,
    [Talents],
    subheading([Artistic Appraisal]),
    [#dice("dd"): Do stuff with this talent, spend #symbol[aa] for other stuff like #dice("bb").],
    [#dice("dd"): Do stuff with this talent, spend #symbol[aa] for other stuff like #dice("bb").],
  )
)

Thhis is a test with #dice("ygbswpr") dice and #symbol("adfhjklstcgpzYZ") symbols.

#stat-block(pc-id: "1")

#stat-block(characteristics: (Brawn: "2", Agility: "2", Intellect: "3", Cunning: "4", Willpower: "5", Presence: "1"))


#stat-block(
  characteristics: (Brawn: "2", Agility: "2", Intellect: "3", Cunning: "4", Willpower: "5", Presence: "1"),
  title: "Character Title")

#stat-block(
  characteristics: (Brawn: "2", Agility: "2", Intellect: "3", Cunning: "4", Willpower: "5", Presence: "1"),
  social-power: "5",
  combat-power: "6",
  general-power: "7",
)

#stat-block(
  characteristics: (Brawn: "2", Agility: "2", Intellect: "3", Cunning: "4", Willpower: "5", Presence: "1"),
  title: "Character Title",
  social-power: "5",
  combat-power: "6",
  general-power: "7",
)

#stat-block(
  characteristics: (Brawn: "2", Agility: "2", Intellect: "3", Cunning: "4", Willpower: "5", Presence: "1"),
  soak: "4",
  wounds: "8",
  ranged-defense: "1",
  melee-defense: "0",
)

#stat-block(
  characteristics: (Brawn: "2", Agility: "2", Intellect: "3", Cunning: "4", Willpower: "5", Presence: "1"),
  soak: "4",
  wounds: "8",
  ranged-defense: "1",
  melee-defense: "0",
  strain: 10,
)

#vehicle-stat-block(
  title: "Vehicle Stat Block",
  sil: 4,
  speed: 3,
  handling: "-2",
  defense: 1,
  armor: 2,
  ht: 8,
  ss: 12,
)
