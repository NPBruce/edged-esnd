#let system = state("edged", (:))

#let bebas-smallcaps(size, body) = {
  set text(size: size)
  show regex("[[:upper:]]+"): set text(size: size * 1.2)
  body
}

// String to convert to special symbols:
//    Advantage: a
//    Despair: d
//    Failure: f
//    Threat: h
//    Solid Square: j
//    Solid Diamond: k
//    Solid Hexagon: l
//    Success: s
//    Triumph: t
//    Combat Rating: c
//    General Rating: g
//    Social Rating: p
//    Dark Side: z
//    Force Point (Dark): z
//    Force Point (Any): Y
//    Force Point (Light): Z
#let symbol(body) = context {
  let str_body = if type(body) == str {body} else {body.text}
  let font = "GenesysGlyphsAndDice"
  if (system.get().dice == "Star Wars"){
    str_body = str_body.replace("t", "x")
    str_body = str_body.replace("h", "t")
    str_body = str_body.replace("d", "y")
    font = "EotE Symbol"
  }
  for character in str_body.split("") {
    if character in ("z", "Y", "Z") {
      font = "EotE Symbol"
    }
    if character in ("c", "g", "p") {
      font = "GenesysGlyphsAndDice"
    }
    text(font: font,
    )[#character]
  }
}

#let draw-outline(space_size, body, color) = {
  let inner_scale = if system.get().dice == "Star Wars" {70%} else {100%}
  let outer_scale = if system.get().dice == "Star Wars" {85%} else {125%}
  box(
    if(color == white){
      text(
        fill: black,
        scale(
        x: outer_scale, y: outer_scale,
        body
        )
      )
    }
    else {
      text(
      scale(
      x: outer_scale, y: outer_scale,
      body
      ))
    } +
    place(
      horizon + center,
      scale(
        x: inner_scale, y: inner_scale,
          text(fill:color, body)
        )
    )
  )
}

#let draw-dice(space_size, color, body) = context {
  let font = if (system.get().dice == "Star Wars") {
    "EotE Symbol"
  }
  else {
    "GenesysGlyphsAndDice"
  }
  text(font: font)[#draw-outline(space_size, body, color)]
}

#let w-dice = context {
  if system.get().dice == "Star Wars"{
    draw-dice(10pt, white)[c]
  }
  else {
    draw-dice(10pt, white)[l]
  }
}
#let c-dice = context {
  if system.get().dice == "Star Wars"{
    draw-dice(10pt, rgb("#751317"))[c]
  }
  else {
    draw-dice(10pt, rgb("#751317"))[l]
  }
}
#let p-dice = context {
  if system.get().dice == "Star Wars"{
    draw-dice(10pt, rgb("#FEF035"))[c]
  }
  else {
    draw-dice(10pt, rgb("#FEF035"))[l]
  }
}

#let d-dice = context {
  if system.get().dice == "Star Wars"{
    draw-dice(8pt, rgb("#52287E"))[d]
  }
  else {
    draw-dice(7pt, rgb("#52287E"))[k]
  }
}

#let a-dice = context {
  if system.get().dice == "Star Wars"{
    draw-dice(8pt, rgb("#46AC4E"))[d]
  }
  else {
    draw-dice(8pt, rgb("#46AC4E"))[k]
  }
}

#let s-dice = context {
  if system.get().dice == "Star Wars"{
    draw-dice(9pt, black)[b]
  }
  else {
    draw-dice(9pt, black)[j]
  }
}

#let b-dice = context {
  if system.get().dice == "Star Wars"{
    draw-dice(9pt, rgb("#76CDDB"))[b]
  }
  else {
    draw-dice(9pt, rgb("#76CDDB"))[j]
  }
}

// String to convert to dice symbols
//    Challenge (red) c, r
//    Difficulty (purple) d, p
//    Setback (black) s
//    Proficiency (yellow) y
//    Ability (green) g, a
//    Boost (blue) b
//    Force (white) w, f
#let dice(body) = {
  for character in body.split("") {
    if character == "c" or character == "r" {
      c-dice
    }
    if character == "d" or character == "p" {
      d-dice
    }
    if character == "s" {
      s-dice
    }
    if character == "y" {
      p-dice
    }
    if character == "a" or character == "g" {
      a-dice
    }
    if character == "b" {
      b-dice
    }
    if character == "w" or character == "f" {
      w-dice
    }
  }
}

#let skill-dice(num_a, num_b) = {
  let min_num = calc.min(num_a, num_b)
  let max_num = calc.max(num_a, num_b)
  for i in range(0, min_num) {
    p-dice
  }
  for i in range(min_num, max_num) {
    a-dice
  }
}

// Fillable line for a number
// If max is provided a number is included to the right
#let statline(current: "", max: "", name: "") = context {
  let attr_font = system.get().visual.attribute-font
  if max == "" {
    block({
      image(system.get().visual.images.statline)
      place(left + horizon, dx: 20pt, dy: -20%, text(font: attr_font, size: 20pt, current))
      place(left + horizon, dx: 20pt, dy: 27%, text(font: attr_font, white, size: 8pt, name))
    })
  }
  else {
    block({
      image(system.get().visual.images.statline-max)
      place(left + horizon, dx: 16pt, dy: -20%, text(font: attr_font, size: 20pt, current))
      if system.get().visual.name == "Genesys-Green" {
        place(center + horizon, dx: 41.5%, dy: -20%, text(font: attr_font, white, size: 20pt, strong(max)))
      }
      else {
        place(center + horizon, dx: 41.5%, dy: -20%, text(font: attr_font, size: 20pt, strong(max)))
      }
      place(left + horizon, dx: 20pt, dy: 27%, text(font: attr_font, white, size: 8pt, name))
    })
  }
}
        //place(center + horizon, dx: -40.8%, dy: 30%, text(white, size: 8pt, "BRAWN"))
// Block with soak, defences and fillable number
// Default name for stat is EXPERIENCE
#let defence(soak: "0", melee: "0", ranged: "0", statline: "", statline_name: "EXPERIENCE") = context {
  let attr_font = system.get().visual.attribute-font
  block({
    image(system.get().visual.images.defence)
    place(center + horizon, dx: -41.5%, dy: -10%, text(font: attr_font, size: 20pt, strong(soak)))
    place(center + horizon, dx: -25%, dy: -10%, text(font: attr_font, size: 20pt, strong(melee)))
    place(center + horizon, dx: -8.6%, dy: -10%, text(font: attr_font, size: 20pt, strong(ranged)))
    place(center + horizon, dx: 9%, dy: -10%, text(font: attr_font, size: 20pt, strong(statline)))
    place(center + horizon, dx: -41.5%, dy: 30%, text(font: attr_font, white, size: 8pt, "SOAK"))
    place(center + horizon, dx: -16.8%, dy: -38%, text(font: attr_font, white, size: 8pt, "DEFENCE"))
    place(center + horizon, dx: -25%, dy: 30%, text(font: attr_font, white, size: 8pt, "MELEE"))
    place(center + horizon, dx: -8.6%, dy: 30%, text(font: attr_font, white, size: 8pt, "RANGED"))
    place(left + horizon, dx: 57%, dy: 30%, text(font: attr_font, white, size: 8pt, statline_name))
})
}

// Block with soak, defences and fillable number
// Default name for stat is EXPERIENCE
#let sw-defence(soak: "0", melee: "0", ranged: "0", wounds: "0", wounds-threshold: "0", strain: "0", strain-threshold: "0") = context {
  block({
    image("img/Star Wars/pc-stats.png")
    place(center + horizon, dx: -37.6%, dy: -25.5%, text(size: 17pt, strong(soak)))
    place(center + horizon, dx: -33.5%, dy: 25%, text(size: 17pt, strong(melee)))
    place(center + horizon, dx: -41.7%, dy: 25%, text(size: 17pt, strong(ranged)))
    place(center + horizon, dx: -17%, dy:-25.5%, text(size: 17pt, strong(wounds-threshold)))
    place(left + horizon, dx: 38.5%, dy: -25.5%, text(size: 17pt, strong(wounds)))
    place(center + horizon, dx: -17%, dy:25%, text(size: 17pt, strong(strain-threshold)))
    place(left + horizon, dx: 38.5%, dy: 25%, text(size: 17pt, strong(strain)))
})
}

#let genesys_skills() = {(
  "Brawl": (attribute: "Brawn", category: "Combat"),
  "Gunnery": (attribute: "Agility", category: "Combat", setting: ("Steampunk", "Weird War", "Modern Day", "Science Fiction", "Space Opera")),
  "Melee": (attribute: "Brawn", category: "Combat", setting: ("Steampunk", "Weird War", "Modern Day", "Science Fiction", "Space Opera")),
  "Melee (Heavy)": (attribute: "Brawn", category: "Combat", setting: ("Fantasy")),
  "Melee (Light)": (attribute: "Brawn", category: "Combat", setting: ("Fantasy")),
  "Ranged": (attribute: "Agility", category: "Combat", setting: ("Fantasy")),
  "Ranged (Heavy)": (attribute: "Agility", category: "Combat", setting: ("Steampunk", "Weird War", "Modern Day", "Science Fiction", "Space Opera")),
  "Ranged (Light)": (attribute: "Agility",  category: "Combat", setting: ("Steampunk", "Weird War", "Modern Day", "Science Fiction", "Space Opera")),

  "Arcana": (attribute: "Intellect", category: "MAGIC", setting: ("Fantasy")),
  "Divine": (attribute: "Willpower", category: "MAGIC", setting: ("Fantasy")),
  "Primal": (attribute: "Cunning", category: "MAGIC", setting: ("Fantasy")),

  "Charm": (attribute: "Presence", category: "Social"),
  "Coercion": (attribute: "Willpower", category: "Social"),
  "Deception": (attribute: "Cunning", category: "Social"),
  "Leadership": (attribute: "Presence", category: "Social"),
  "Negotiation": (attribute: "Presence", category: "Social"),

  "Alchemy": (attribute: "Intellect", category: "General", setting: ("Fantasy", "Steampunk", "Weird War")),
  "Astrocartography": (attribute: "Intellect", category: "General", setting: ("Space Opera")),
  "Athletics": (attribute: "Brawn", category: "General"),
  "Computers": (attribute: "Intellect", category: "General", setting: ("Modern Day", "Science Fiction", "Space Opera")),
  "Cool": (attribute: "Presence", category: "General"),
  "Coordination": (attribute: "Agility", category: "General"),
  "Discipline": (attribute: "Willpower", category: "General"),
  "Driving": (attribute: "Agility", category: "General", setting: ("Steampunk", "Weird War", "Modern Day", "Science Fiction", "Space Opera")),
  "Mechanics": (attribute: "Intellect", category: "General"),
  "Medicine": (attribute: "Intellect", category: "General"),
  "Operating": (attribute: "Intellect", category: "General"),
  "Perception": (attribute: "Cunning", category: "General"),
  "Piloting": (attribute: "Agility", category: "General", setting: ("Weird War", "Modern Day", "Science Fiction", "Space Opera")),
  "Resilience": (attribute: "Brawn", category: "General"),
  "Riding": (attribute: "Agility", category: "General", setting: ("Fantasy", "Steampunk")),
  "Skulduggery": (attribute: "Cunning", category: "General"),
  "Stealth": (attribute: "Agility", category: "General"),
  "Streetwise": (attribute: "Cunning", category: "General"),
  "Survival": (attribute: "Cunning", category: "General"),
  "Vigilance": (attribute: "Willpower", category: "General"),

  "Knowledge": (attribute: "Intellect", category: "Knowledge"),
)}

#let trimmed_skills(setting) = {
  let skills = genesys_skills()

  let base-setting = setting
  if setting == "Star Wars" {
    base-setting = "Space Opera"
  }
  for (skill-name, skill-details) in genesys_skills() {
    if "setting" in skill-details {
      if not base-setting in skill-details.at("setting"){
        skills.remove(skill-name)
      }
    }
  }

  if setting == "Star Wars" {
    base-setting = "Science Fiction"
    skills.insert("Lightsaber", (attribute: "Brawn", category: "Combat"))
    
    skills.remove("Driving")
    skills.remove("Operating")
    skills.remove("Astrocartography")
    skills.insert("Astrogation", (attribute: "Intellect", category: "General"))
    skills.remove("Piloting")
    skills.insert("Piloting (Planetary)", (attribute: "Agility", category: "General"))
    skills.insert("Piloting (Space)", (attribute: "Agility", category: "General"))

    skills.remove("Knowledge")
    skills.insert("Core Worlds", (attribute: "Intellect", category: "Knowledge"))
    skills.insert("Education", (attribute: "Intellect", category: "Knowledge"))
    skills.insert("Lore", (attribute: "Intellect", category: "Knowledge"))
    skills.insert("Outer Rim", (attribute: "Intellect", category: "Knowledge"))
    skills.insert("Underworld", (attribute: "Intellect", category: "Knowledge"))
    skills.insert("Warfare", (attribute: "Intellect", category: "Knowledge"))
    skills.insert("Xenology", (attribute: "Intellect", category: "Knowledge"))
  }
  
  return skills
}

#let create-visual(theme) = {
  if theme == "Star Wars" {
    (
      name: "Star Wars",
      images: (
        statline-max: "img/Genesys/statline-max.png",
        statline: "img/Genesys/statline.png",
        attributes: "img/Star Wars/attributes.png",
        defence: "img/Genesys/defence.png",
        background: image("img/Star Wars/eotepage.jpg", width: 100%, height: 100%),
      ),
      colors: (
        strong: rgb("#354456"),
        mid:  rgb("#51634b"),
        weak: rgb("dadbd6"),
        alternate: rgb("dadbd6").transparentize(65%),
        text-box: rgb("#2D4864"),
        image-box: rgb("#58180D"),
        heading: rgb("#00C0F2"),
      ),
      symbol-font: "EotE Symbol",
      text-font: "Minion Pro",
      attribute-font: "Bebas Neue",
    )
  }
  if theme == "Genesys" {
    (
      name: "Genesys",
      images: (
        statline-max: "img/Genesys/statline-max.png",
        statline: "img/Genesys/statline.png",
        attributes: "img/Genesys/Foundry/Stat_Block_0.png",
        defence: "img/Genesys/defence.png",
        background: rotate(90deg, reflow:true, image("img/Genesys/Foundry/Genesys Background.png", width: 100%, height: 100%)),
      ),
      colors: (
        strong: rgb("#F69337"),
        mid:  rgb("#2D4864"),
        weak: rgb("E0F4FC"),
        alternate: rgb("E0F4FC").transparentize(65%),
        text-box: rgb("#2D4864"),
        image-box: rgb("#F69337"),
        heading: rgb("#00C0F2"),
      ),
      symbol-font: "GenesysGlyphsAndDice",
      text-font: "Minion Pro",
      attribute-font: "Bebas Neue",
    )
  }
  if theme == "Genesys-Green" {
    (
      name: "Genesys-Green",
      images: (
        statline-max: "img/Genesys-Green/statline-max.png",
        statline: "img/Genesys/statline.png",
        attributes: "img/Genesys-Green/attributes.png",
        defence: "img/Genesys/defence.png",
        background: image("img/Genesys-Green/background.webp", width: 100%, height: 100%),
      ),
      colors: (
        strong: rgb("#608060"),
        mid: rgb("#004000"),
        weak: rgb("D0E0D0").transparentize(65%),
        alternate: rgb("E0F4FC").transparentize(65%),
        text-box: rgb("#608060"),
        image-box: rgb("#004000"),
        heading: rgb("#608060"),
      ),
      symbol-font: "GenesysGlyphsAndDice",
      text-font: "Minion Pro",
      attribute-font: "Bebas Neue",
   )
  }
}

// Creat system data
// type: Base skills/dice/format parameter options (defualt Star Wars):
//    "Star Wars"
//    "Steampunk"
//    "Weird War"
//    "Modern Day"
//    "Fantasy"
//    "Science Fiction"
//    "Space Opera"
// dice: "Star Wars" or "Genesys", default based on system type
// visual: "Star Wars", "Genesys" or "Genesys-Green", default based on system type
#let create-system(type: "Star Wars", dice: "", visual: "") = {
  let data = (:)
  
  data.insert("skills", trimmed_skills(type))
  
  if dice == "" {
    if type == "Star Wars"{
      data.insert("dice", type)
    }
    else{
      data.insert("dice", "Genesys")
    }
  }
  else {
    data.insert("dice", "Genesys")
  }
  
  if visual == "" {
    if type == "Star Wars" {
      data.insert("visual", create-visual("Star Wars"))
    }
    else{
      data.insert("visual", create-visual("Genesys"))
    }
  }
  else {
    data.insert("visual", create-visual(visual))
  }

  data.insert("pc", (:))
  
  system.update(x => data)
  show table.cell: it => {
    if it.y == 0 {
      table.cell(
        fill: green.lighten(60%),
      )[A]
    } else {
      it
    }
  }

  //      if y == 0 { data.visual.colors.strong }
  system.update(x => data)
}

// Add data for player character Accepts attributes as parameters, default 2
// create-system must be called first
// unique id must be specified for the pc
#let add-pc(id,
  Brawn: 2,
  Agility: 2,
  Intellect: 2,
  Cunning: 2,
  Willpower: 2,
  Presence: 2) = {
  system.update(data =>  {
    let pc = (
      attr: (
        "Brawn": Brawn,
        "Agility": Agility,
        "Intellect": Intellect,
        "Cunning": Cunning,
        "Willpower": Willpower,
        "Presence": Presence,
      ),
      skills: data.at("skills")
    )
    data.at("pc").insert(id, pc)
    data
  })
}

// Set a skill to a rank
// pc-id: string identifying PC
// skills: Dictionary of skill name as rank as integer
#let set-skill(pc-id, skills) = {
  system.update(data => {
    if pc-id != "" {
      for (skill-name, rank) in skills {
        if skill-name in data.at("pc").at(pc-id).at("skills") {
          data.at("pc").at(pc-id).at("skills").at(skill-name).insert("rank", rank)
        }
      }
    }
    else {
      for (skill-name, rank) in skills {
        if skill-name in data.at("skills") {
          data.at("skills").at(skill-name).insert("rank", rank)
        }
      }
    }
    data
  })
}

// Skill to remove
// skill: name of skill
// id: if specified only remove from this PC
#let remove-skill(skill, id: "") = {
  system.update(data => {
    if id == "" {
      if skill in data.at("skills") {
        data.at("skills").remove(skill)
      }
    }
    else {
      if skill in data.at("pc").at(id).at("skills") {
        data.at("pc").at(id).at("skills").remove(skill)
      }
    }
    data
  })
}

// Skill to add
// category: category for skill table
// skill: name of skill
// attribute: "Brawn", "Agility", "Intellect", "Cunning", "Willpower" or "Presence"
// id: if specified only add to this PC
#let add-skill(category, skill, attribute, id: "") = {
  system.update(data => {
    if id == "" {
      data.at("skills").insert(skill, (category: category, attribute: attribute))
    }
    else {
      data.at("pc").at(id).at("skills").insert(skill, (category: category, attribute: attribute))
    }
    data
  })
}

// Weapon to add
// id: id of PC to add weapon
// name: name of weapon
// skill: skill name for dice, ommit for custom
// range: range to display
// damage: string of damage to display, default "+0"
// crit: int of crit rating
// abilities: array of content
// extra-dice: string of dice symbols to add to dice pool
#let add-weapon(pc-id, name: "", skill: "", range_in: "Engaged", damage: "+0", crit: 0, abilities: (), extra-dice: "") = {
  system.update(data => {
    let pc = data.at("pc").at(pc-id)
    let full_abilities = abilities
    if crit > 0 {
      let crit_string = ""
      for i in range(crit) {
        crit_string = crit_string + symbol("a")
      }
      full_abilities.insert(0, crit_string + ": Critical Injury")
    }
    let weapon = (
      name: name,
      skill: skill,
      range: range_in,
      damage: damage,
      abilities: full_abilities,
      extra-dice: extra-dice
    )
    if not "weapons" in pc {
      data.at("pc").at(pc-id).insert("weapons", ())
    }
    data.at("pc").at(pc-id).at("weapons").push(weapon)
  data
  })
}

#let characteristics-block-sw(characteristics) = context {
  let attr_font = system.get().visual.attribute-font
  text(font: attr_font,
    block({
      let image-path = system.get().visual.images.attributes
      image(image-path)
      place(center + horizon, dx: -39.3%, dy: -0%, text(size: 20pt, strong(str(characteristics.at("Brawn")))))
      place(center + horizon, dx: -23.5%, dy: -0%, text(size: 20pt, strong(str(characteristics.at("Agility")))))
      place(center + horizon, dx: -7.8%, dy: -0%, text(size: 20pt, strong(str(characteristics.at("Intellect")))))
      place(center + horizon, dx: 7.8%, dy: -0%, text(size: 20pt, strong(str(characteristics.at("Cunning")))))
      place(center + horizon, dx: 23.5%, dy: -0%, text(size: 20pt, strong(str(characteristics.at("Willpower")))))
      place(center + horizon, dx: 39.3%, dy: -0%, text(size: 20pt, strong(str(characteristics.at("Presence")))))
    }))
}

#let characteristics-block-genesys-all(characteristics, soak, wounds, melee-defense, ranged-defense, strain) = context {
  let attr_font = system.get().visual.attribute-font
  let image-path = "img/Genesys/Foundry/Stat_Block_4.png"
  text(font: attr_font,
    block({
      image(image-path)
      place(center + horizon, dx: -41.3%, dy: -32%, text(size: 20pt, strong(str(characteristics.at("Brawn")))))
      place(center + horizon, dx: -25%, dy: -32%, text(size: 20pt, strong(str(characteristics.at("Agility")))))
      place(center + horizon, dx: -8.4%, dy: -32%, text(size: 20pt, strong(str(characteristics.at("Intellect")))))
      place(center + horizon, dx: 8.0%, dy: -32%, text(size: 20pt, strong(str(characteristics.at("Cunning")))))
      place(center + horizon, dx: 24.5%, dy: -32%, text(size: 20pt, strong(str(characteristics.at("Willpower")))))
      place(center + horizon, dx: 41.0%, dy: -32%, text(size: 20pt, strong(str(characteristics.at("Presence")))))
      place(center + horizon, dx: -40.8%, dy: -3%, text(white, size: 8pt, "BRAWN"))
      place(center + horizon, dx: -24.4%, dy: -3%, text(white, size: 8pt, "AGILITY"))
      place(center + horizon, dx: -8.2%, dy: -3%, text(white, size: 8pt, "INTELLECT"))
      place(center + horizon, dx: 8.2%, dy: -3%, text(white, size: 8pt, "CUNNING"))
      place(center + horizon, dx: 24.5%, dy: -3%, text(white, size: 8pt, "WILLPOWER"))
      place(center + horizon, dx: 41%, dy: -3%, text(white, size: 8pt, "PRESENCE"))

      place(center + horizon, dx: -37.0%, dy: 38%, text(size: 17pt, strong(str(soak))))
      place(center + horizon, dx: -37%, dy: 20%, text(white, style: "italic",size: 8pt, "Soak Value"))

      place(center + horizon, dx: -12.5%, dy: 38%, text(size: 17pt, strong(str(wounds))))
      place(center + horizon, dx: -12.5%, dy: 20%, text(white, style: "italic",size: 8pt, "Wound Threshold"))

      place(center + horizon, dx: 12.5%, dy: 38%, text(size: 17pt, strong(str(strain))))
      place(center + horizon, dx: 12.5%, dy: 20%, text(white, style: "italic",size: 8pt, "Strain Threshold"))

      place(center + horizon, dx: 33%, dy: 38%, text(size: 17pt, strong(str(melee-defense))))
      place(center + horizon, dx: 41%, dy: 38%, text(size: 17pt, strong(str(ranged-defense))))
      place(center + horizon, dx: 37%, dy: 20%, text(white, style: "italic",size: 8pt, "M/R Defense"))
}))
}

#let characteristics-block-genesys-base(characteristics) = context {
  let attr_font = system.get().visual.attribute-font
  let image-path = system.get().visual.images.attributes
  text(font: attr_font,
    block({
      image(image-path)
      place(center + horizon, dx: -41.3%, dy: -20%, text(size: 20pt, strong(str(characteristics.at("Brawn")))))
      place(center + horizon, dx: -25%, dy: -20%, text(size: 20pt, strong(str(characteristics.at("Agility")))))
      place(center + horizon, dx: -8.4%, dy: -20%, text(size: 20pt, strong(str(characteristics.at("Intellect")))))
      place(center + horizon, dx: 8.0%, dy: -20%, text(size: 20pt, strong(str(characteristics.at("Cunning")))))
      place(center + horizon, dx: 24.5%, dy: -20%, text(size: 20pt, strong(str(characteristics.at("Willpower")))))
      place(center + horizon, dx: 41.0%, dy: -20%, text(size: 20pt, strong(str(characteristics.at("Presence")))))
      place(center + horizon, dx: -40.8%, dy: 30%, text(white, size: 8pt, "BRAWN"))
      place(center + horizon, dx: -24.4%, dy: 30%, text(white, size: 8pt, "AGILITY"))
      place(center + horizon, dx: -8.2%, dy: 30%, text(white, size: 8pt, "INTELLECT"))
      place(center + horizon, dx: 8.2%, dy: 30%, text(white, size: 8pt, "CUNNING"))
      place(center + horizon, dx: 24.5%, dy: 30%, text(white, size: 8pt, "WILLPOWER"))
      place(center + horizon, dx: 41%, dy: 30%, text(white, size: 8pt, "PRESENCE"))
    }))
}

#let characteristics-block-genesys-rival(characteristics, soak, wounds, melee-defense, ranged-defense) = context {
  let attr_font = system.get().visual.attribute-font
  let image-path = "img/Genesys/Foundry/Stat_Block_3.png"
  text(font: attr_font,
    block({
      image(image-path)
      place(center + horizon, dx: -41.3%, dy: -32%, text(size: 20pt, strong(str(characteristics.at("Brawn")))))
      place(center + horizon, dx: -25%, dy: -32%, text(size: 20pt, strong(str(characteristics.at("Agility")))))
      place(center + horizon, dx: -8.4%, dy: -32%, text(size: 20pt, strong(str(characteristics.at("Intellect")))))
      place(center + horizon, dx: 8.0%, dy: -32%, text(size: 20pt, strong(str(characteristics.at("Cunning")))))
      place(center + horizon, dx: 24.5%, dy: -32%, text(size: 20pt, strong(str(characteristics.at("Willpower")))))
      place(center + horizon, dx: 41.0%, dy: -32%, text(size: 20pt, strong(str(characteristics.at("Presence")))))
      place(center + horizon, dx: -40.8%, dy: -3%, text(white, size: 8pt, "BRAWN"))
      place(center + horizon, dx: -24.4%, dy: -3%, text(white, size: 8pt, "AGILITY"))
      place(center + horizon, dx: -8.2%, dy: -3%, text(white, size: 8pt, "INTELLECT"))
      place(center + horizon, dx: 8.2%, dy: -3%, text(white, size: 8pt, "CUNNING"))
      place(center + horizon, dx: 24.5%, dy: -3%, text(white, size: 8pt, "WILLPOWER"))
      place(center + horizon, dx: 41%, dy: -3%, text(white, size: 8pt, "PRESENCE"))

      place(center + horizon, dx: -25.0%, dy: 38%, text(size: 17pt, strong(str(soak))))
      place(center + horizon, dx: -25%, dy: 20%, text(white, style: "italic",size: 8pt, "Soak Value"))

      place(center + horizon, dx: 0%, dy: 38%, text(size: 17pt, strong(str(wounds))))
      place(center + horizon, dx: 0%, dy: 20%, text(white, style: "italic",size: 8pt, "Wound Threshold"))

      place(center + horizon, dx: 21.0%, dy: 38%, text(size: 17pt, strong(str(melee-defense))))
      place(center + horizon, dx: 28.5%, dy: 38%, text(size: 17pt, strong(str(ranged-defense))))
      place(center + horizon, dx: 25%, dy: 20%, text(white, style: "italic",size: 8pt, "M/R Defense"))
}))
}

#let characteristics-block(characteristics, soak: "", wounds: "", ranged-defense: "", melee-defense: "", strain: "") = context {
  let image-path = system.get().visual.images.attributes
  if image-path == "img/Star Wars/attributes.png" {
    characteristics-block-sw(characteristics)
  }
  else {
    if (strain != "") {
      characteristics-block-genesys-all(characteristics, soak, wounds, melee-defense, ranged-defense, strain)
    }
    else if (soak != "") {
      characteristics-block-genesys-rival(characteristics, soak, wounds, melee-defense, ranged-defense)
    }
    else {
      characteristics-block-genesys-base(characteristics)
    }
  }
}

// Draw attribute block of PC
#let attributes(pc-id) = context {
  let pc = system.at(here()).at("pc").at(pc-id)
  characteristics-block(pc.at("attr"))
}

#let power-bar(combat, social, general) = {
  h(1fr)
  box({
    image("img/Genesys/Foundry/Stat Bar.png", width: 44%)
    place(center + horizon, dx: -24%, dy: -5%, text(size: 16pt, font: "Bebas Neue", strong(str(combat))))
    place(center + horizon, dx: 6%, dy: -5%, text(size: 16pt, font: "Bebas Neue", strong(str(social))))
    place(center + horizon, dx: 35.5%, dy: -5%, text(size: 16pt, font: "Bebas Neue", strong(str(general))))
  })
}

#let stat-block(
  pc-id: "",
  characteristics: (:),
  soak: "",
  ranged-defense: "",
  melee-defense: "",
  wounds: "",
  strain: "",
  social-power: "",
  combat-power: "",
  general-power: "",
  title: "") = context {
  set par(spacing: 4pt)
  let _characteristics = characteristics
  if(characteristics.len() == 0) {
    _characteristics = system.at(here()).at("pc").at(pc-id).at("attr")
  }
  if(title != "") {
    bebas-smallcaps(14pt, text(rgb("#2E6DA4"), font: "Bebas Neue", title))
  }
  if(general-power != "") {
    power-bar(combat-power, social-power, general-power)
  }
  characteristics-block(_characteristics, soak: soak, wounds: wounds, melee-defense: melee-defense, ranged-defense: ranged-defense, strain: strain)
}

#let vehicle-stat-block(
  sil: "",
  speed: "",
  handling: "",
  armor: "",
  defense: "",
  ht: "",
  ss: "",
  title: "") = context {
  set par(spacing: 4pt)
  if(title != "") {
    bebas-smallcaps(14pt, text(rgb("#2E6DA4"), font: "Bebas Neue", title))
  }
  let attr_font = system.get().visual.attribute-font
  text(font: attr_font,
    block({
      image("img/Genesys/Foundry/Stat_Block_Vehicle.png")
      place(center + horizon, dx: -41%, dy: -27%, text(size: 20pt, strong(str(sil))))
      place(center + horizon, dx: -41%, dy: 7%, text(white, size: 8pt, "Silhouette"))

      place(center + horizon, dx: -24.5%, dy: -27%, text(size: 20pt, strong(str(speed))))
      place(center + horizon, dx: -24.5%, dy: 7%, text(white, size: 8pt, "Max Speed"))

      place(center + horizon, dx: -8.5%, dy: -27%, text(size: 20pt, strong(str(handling))))
      place(center + horizon, dx: -8.5%, dy: 7%, text(white, size: 8pt, "Handling"))

      place(center + horizon, dx: 12%, dy: -18%, text(size: 17pt, strong(str(handling))))
      place(center + horizon, dx: 12%, dy: -39.5%, text(white, style: "italic", size: 8pt, "Defense"))

      place(center + horizon, dx: 36.5%, dy: -18%, text(size: 17pt, strong(str(armor))))
      place(center + horizon, dx: 36.5%, dy: -39.5%, text(white, style: "italic", size: 8pt, "Armor"))

      place(center + horizon, dx: 12%, dy: 34%, text(size: 17pt, strong(str(ht))))
      place(center + horizon, dx: 12%, dy: 13%, text(white, style: "italic", size: 8pt, "SS Threshold"))

      place(center + horizon, dx: 36.5%, dy: 34%, text(size: 17pt, strong(str(ss))))
      place(center + horizon, dx: 36.5%, dy: 13%, text(white, style: "italic", size: 8pt, "SS Threshold"))
    }))
}

#let table-heading(heading, table) = {
  set par(spacing: 4pt)
  text(rgb("#2E6DA4"), size: 15pt, font: "Bebas Neue", strong(heading))
  table
}

#set table(
  stroke: 0.5pt,
  inset: 4pt,
  align: horizon,
  fill: (_, y) =>
    //if y == 0 { rgb("#F69337") }
    if y == 0 { system.get().visual.colors.strong }
    else if calc.odd(y) { rgb("E2F4FC") }
    else { rgb("E2F4FC").transparentize(100%) },
)

#let subheading-color = context {
    system.get().visual.colors.mid
}

#let subheading-color(fill_color, ..headers) = table.header(
    level: 2,
    ..headers.pos().map(cell => {
    if cell.func() == table.cell {
      let fields = cell.fields()
      if not "fill" in fields {
        fields.insert("fill", fill_color)
      }
      table.cell(bebas-smallcaps(10pt, text(white, font: "Bebas Neue", strong(fields.remove("body")))), ..fields)
    }
    else {
      table.cell(fill: fill_color, bebas-smallcaps(10pt, text(white, font: "Bebas Neue", strong(cell))))
    }
  }),
)

#let subheading(..headers) = subheading-color(rgb("#123456"), ..headers)

#let subheading-internal(..headers) = subheading-color(system.get().visual.colors.mid, ..headers)

#show table.cell: it => {
  if it.y == 0 {
    set text(white)
    strong(it)
  } else {
    it
  }
}

// Draw symbol reference table
#let symbols-table() = table(
  columns: (16pt, 3fr, 48pt, 3.2fr, 18pt, 3fr),
  table.cell(colspan: 2)[DICE], table.cell(colspan: 2)[DIFFICULTY], table.cell(colspan: 2)[SYMBOLS],
  table.cell(align: center)[#dice("y")], [Proficiency], table.cell(align: center)[-], [Simple], table.cell(align: center)[#symbol[t]], [Triumph],
  table.cell(align: center)[#dice("a")], [Ability], table.cell(align: center)[#dice("d")], [Easy], table.cell(align: center)[#symbol[d]], [Despair],
  table.cell(align: center)[#dice("b")], [Boost], table.cell(align: center)[#dice("dd")], [Average], table.cell(align: center)[#symbol[s]], [Success],
  table.cell(align: center)[#dice("c")], [Challenge], table.cell(align: center)[#dice("ddd")], [Hard], table.cell(align: center)[#symbol[f]], [Failure],
  table.cell(align: center)[#dice("d")], [Difficulty], table.cell(align: center)[#dice("dddd")], [Daunting], table.cell(align: center)[#symbol[a]], [Advantage],
  table.cell(align: center)[#dice("s")], [Setback], table.cell(align: center)[#dice("ddddd")], [Formidable], table.cell(align: center)[#symbol[h]], [Threat],
)

#let skills_table(pc-id) = context {
  let pc = system.get().at("pc").at(pc-id)
  let attr = pc.at("attr")
  let skills = pc.at("skills")

  let categories = ()
  for (skill-name, skill-detail) in skills {
    if not skill-detail.at("category") in categories {
      categories.push(skill-detail.at("category"))
    }
  }
  
  let cells = (table.header([SKILL], [ATTRIBUTE], [RANK], [DICE]),)
  for category in categories {
      cells.push(subheading-internal(table.cell(colspan: 4,category)))
      for skill in skills.keys().sorted() {
        if skills.at(skill).at("category") == category {
          cells.push(skill)
          cells.push(skills.at(skill).at("attribute"))
          let rank = if "rank" in skills.at(skill) {
            skills.at(skill).at("rank")
          }
          else {
            0
          }
          cells.push(table.cell(align: center, str(rank)))
          let attr_num = attr.at(skills.at(skill).at("attribute"))
          cells.push(skill-dice(attr_num, rank))
        }
      }
    }
  
  table(
    columns: (1fr, 72pt, 39pt, 58pt),
    ..cells,
  )
}

#let weapons_table(pc-id) = context {
  let pc = system.get().at("pc").at(pc-id)
  if not "weapons" in pc { return }
  let weapons = pc.at("weapons")
  let attr = pc.at("attr")
  let skills = pc.at("skills")
  let cells = ([WEAPON], [DAMAGE], [RANGE], [DICE])
  for weapon in weapons {
      cells.push(table.cell(rowspan: weapon.at("abilities").len()+1, weapon.at("name")))
      if weapon.at("damage").first() == "+"{
        let add_dmg = int(weapon.at("damage").slice(1))
        cells.push(weapon.at("damage")+" (" + str(attr.at("Brawn") + add_dmg) + ")")
      }
      else {
        cells.push(weapon.at("damage"))
      }
      cells.push(weapon.at("range"))

      if not weapon.at("skill") in skills {
          cells.push(dice(weapon.at("extra-dice")))  
      }
      else {
        let attr_num = attr.at(skills.at(weapon.at("skill")).at("attribute"))
        let rank = if "rank" in skills.at(weapon.at("skill")) {
          skills.at(weapon.at("skill")).at("rank")
        }
        else {
          0
        }
        cells.push(skill-dice(attr_num, rank) + dice(weapon.at("extra-dice")))  
      }
      for item in weapon.at("abilities"){
        cells.push(table.cell(colspan: 3, item))
      }
    }
  
  table(
    columns: (1fr, 60pt, 60pt, 60pt),
    ..cells,
  )
}

#let example(heading: "", content) = context {
block(
  fill: black.transparentize(85%),
  inset: 5pt,
  radius: (bottom-right: 15pt),
  if(heading != "") {
    text(size: 11pt, fill: rgb("#2E6DA4"), font: system.get().visual.attribute-font, heading)
    parbreak()
  } +
  text(content))
}

#let read-aloud(heading: "", content) = context {
block(
  stroke: 2.5pt + tiling(size: (2pt, 2pt))[#place(line(stroke: rgb("#d2222A"), start: (0%, 0%), end: (100%, 100%)))],
  inset: 5pt,
  radius: (bottom-right: 15pt),
  if(heading != "") {
    text(size: 11pt, fill: rgb("#2E6DA4"), font: system.get().visual.attribute-font, heading)
    parbreak()
  } +
  text(style: "italic", fill: rgb("#d2222A"), content))
}


#let side-bar(heading: "", content) = context {
  block(
    fill: system.get().visual.colors.text-box,
    inset: 3pt,
    radius: (bottom-right: 30pt),
    box(
      width: 1fr,
      inset: 5pt,
      stroke: (
        top: 0.5pt + gradient.linear(white, white.transparentize(100%)),
        left: 0.5pt + gradient.linear(white, white.transparentize(100%), angle: 90deg),
      ),
      if(heading != "") {
        underline(stroke: 0.3pt, offset: 2pt, bebas-smallcaps(16pt, align(center, text(weight: "bold", fill: rgb("#F36B21"), font: system.get().visual.attribute-font, heading))))
      } +
      text(white,content)
    )
  )
}

#let secondary-side-bar(heading: "", content) = context {
  block(
    fill: system.get().visual.colors.text-box,
    inset: 3pt,
    box(
      width: 1fr,
      inset: 5pt,
      stroke: (
        top: 0.5pt + gradient.linear(white, white.transparentize(100%)),
        left: 0.5pt + gradient.linear(white, white.transparentize(100%), angle: 90deg),
      ),
      if(heading != "") {
        underline(stroke: 0.3pt, offset: 2pt, bebas-smallcaps(16pt, align(center, text(weight: "bold", fill: rgb("#F36B21"), font: system.get().visual.attribute-font, heading))))
      } +
      text(white,content)
    )
  )
}

#let image-box(content) = context {
  block(
    fill: system.get().visual.colors.image-box,
    inset: 6pt,
    radius: 10pt,
    content)
}

#let disclaimer(heading: "", content) = context {
  let main_colour = rgb("#d2222A")
  block(
    inset: 6pt,
    stroke: (
      left: 1.5pt + gradient.linear(
        (main_colour.transparentize(100%), 0%),
        (main_colour.transparentize(100%), 66%),
        (main_colour, 67%),
        (main_colour, 100%),
      angle: 90deg),
      right: 1.5pt + gradient.linear(
        (main_colour, 0%),
        (main_colour, 33%),
        (main_colour.transparentize(100%), 34%),
        (main_colour.transparentize(100%), 100%),
      angle: 90deg),
      top: 1.5pt + gradient.linear(
        (main_colour.transparentize(100%), 0%),
        (main_colour.transparentize(100%), 66%),
        (main_colour, 67%),
        (main_colour, 100%),
      ),
      bottom: 1.5pt + gradient.linear(
        (main_colour, 0%),
        (main_colour, 33%),
        (main_colour.transparentize(100%), 34%),
        (main_colour.transparentize(100%), 100%),
      ),
    ),
    if(heading != "") {
      bebas-smallcaps(16pt, align(center, text(weight: "bold", fill: main_colour, font: system.get().visual.attribute-font, heading)))
    } +
    text(fill: main_colour, content)
  )
}

#let edged(body) = context {
  let bg = system.get().visual.images.background
  set page(
    paper: "a4",
    columns: 2,
    margin: (x: 0.8cm, y: 0.8cm),
    background: bg,
  )
  set columns(gutter: 15pt)
  set text(
    size: 10pt,
    font: system.get().visual.text-font,
  )
  let colors = system.get().visual.colors
  set table(
    stroke: 0.5pt,
    inset: 4pt,
    fill: (_, y) =>
      if y == 0 { colors.strong }
      else if calc.odd(y) { colors.weak }
      else { colors.alternate },
  )

  show table.cell: it => {
    if it.y == 0 {
      set text(white, size: 12pt, font: "Bebas Neue")
      strong(it)
    } else {
      set text(size: 7.25pt)
      it
    }
  }
  let h_font = system.get().visual.attribute-font
  let h_colour = system.get().visual.colors.heading
  show heading.where(level: 1): it => {
    align(center, upper(text(weight: "bold", h_colour, font: h_font, size: 45pt, it.body)))
  }
  show heading.where(level: 2): it => {
    underline(extent: -14pt, stroke: 1.2pt + rgb("#D1D2D4"), offset: 2pt, bebas-smallcaps(30pt, text(weight: "bold", h_colour, font: h_font, it.body + "      ")))
  }
  show heading.where(level: 3): it => {
    bebas-smallcaps(16pt, text(h_colour, font: h_font, it.body))
  }
  show heading.where(level: 4): it => {
    bebas-smallcaps(14pt, text(rgb("#2E6DA4"), font: h_font, it.body))
  }
  show heading.where(level: 5): it => {
    text(rgb("#F36B21"), font: h_font, underline(stroke: 0.3pt, offset: 2pt, bebas-smallcaps(13pt, it.body)))
  }
  show heading.where(level: 6): it => {
    text(rgb("#F9A64A"), font: h_font, size: 10pt, it.body)
  }


  set list(marker: text(rgb("#F36B21"), "•"))

  set enum(numbering: n=> text(fill: rgb("#52644A"))[#n.])

  body
}
