#import "/Template/edged-esnd.typ": *

#create-system(type: "Star Wars")

#remove-skill("Lightsaber") 

#show: edged

#table(
  columns: (16pt, 1fr),
  table.cell(colspan: 2, [Force Powers]),
  table.cell(fill: rgb("#51634b"), text(white, [4])), table.cell(fill: rgb("#51634b"), text(white, [Influence])),
  table.cell(colspan: 2, [Discipline Vs Discipline.]),
  table.cell(colspan: 2, [#symbol("z"): Generate negative emotion in engaged target for 1 round.]),
  table.cell(colspan: 2, [#symbol("Z"): Generate positive emotion in engaged target for 1 round.]),
  table.cell(colspan: 2, [#symbol("Y"): Additional Target.]),
  table.cell(colspan: 2, [#symbol("Y"): Increase Range.]),
  table.cell(colspan: 2, [#symbol("Y"): Additional round.]),
  table.cell(colspan: 2, [On Social Check: #symbol("Y"): #symbol("s") or #symbol("a").]),

  table.cell(fill: rgb("#51634b"), text(white, [3])), table.cell(fill: rgb("#51634b"), text(white, [Sense])),
  table.cell(colspan: 2, [#symbol("Y"): Sense livings things within short range.]),
  table.cell(colspan: 2, [#symbol("Y"): Read current thoughts of engaged target.]),
  table.cell(colspan: 2, [#symbol("Y"): Increase Range.]),
  table.cell(colspan: 2, [#symbol("Y"): Additional target.]),

  table.cell(fill: rgb("#51634b"), text(white, [3])), table.cell(fill: rgb("#51634b"), text(white, [Move])),
  table.cell(colspan: 2, [#symbol("Y"): Move Sil 0 object within short range short distance.]),
  table.cell(colspan: 2, [#symbol("Y"): Increase Range.]),
  table.cell(colspan: 2, [#symbol("Y"): Increase target sil.]),
  table.cell(colspan: 2, [Ranged combat check: 10*sil damage.]),

  table.cell(fill: rgb("#51634b"), text(white, [4])), table.cell(fill: rgb("#51634b"), text(white, [Bind])),
  table.cell(colspan: 2, [#symbol("Z"): Immobilize a target in short range.]),
  table.cell(colspan: 2, [#symbol("z"): Immobilize a target in short range, Target takes wounds equal to #symbol("Y") spent ignoring soak.]),
  table.cell(colspan: 2, [#symbol("Y"): Increase Range.]),
  table.cell(colspan: 2, [#symbol("ZZZ") Target is staggered.]),

  table.cell(fill: rgb("#51634b"), text(white, [3])), table.cell(fill: rgb("#51634b"), text(white, [Enhance])),
  table.cell(colspan: 2, [#symbol("Y"): Jump to any location in short range.]),
  table.cell(colspan: 2, [On Athletics check: #symbol("Y"): #symbol("s") or #symbol("a").]),

  table.cell(fill: rgb("#51634b"), text(white, [4])), table.cell(fill: rgb("#51634b"), text(white, [Farsight])),
  table.cell(colspan: 2, [#symbol("Y"): Ignore darkness or blindness.]),
  table.cell(colspan: 2, [#symbol("Y"): See through one object.]),
  table.cell(colspan: 2, [On Vigilance or Perception check: #symbol("Y"): #symbol("s") or #symbol("a").]),

  /* NA
  table.cell(fill: rgb("#51634b"), text(white, [3])), table.cell(fill: rgb("#51634b"), text(white, [Foresee])),
  table.cell(colspan: 2, [#symbol("Y"): Gain vague hints of events to come for the current day.]),
  table.cell(colspan: 2, [On Initiative check: #symbol("Y"): +1 defense for first round, or all allies gain 1 maneuver before first round.]),
  */

  table.cell(fill: rgb("#51634b"), text(white, [4])), table.cell(fill: rgb("#51634b"), text(white, [Harm/Heal])),
  table.cell(colspan: 2, [#symbol("z"): Inflict wounds equal to intelligence to engaged target, ignoring soak (once per activation).]),
  table.cell(colspan: 2, [#symbol("Z"): Heal wounds equal to intelligence to engaged target (once per activation).]),
  table.cell(colspan: 2, [#symbol("Y"): Additional target.]),
  table.cell(colspan: 2, [#symbol("zzzz"): When this power kills a target, restore a character who died this encounter to life.]),
  table.cell(colspan: 2, [#symbol("ZZ"): Restore strain equal to intelligence on target.]),
)

#colbreak()

#table(
  table.cell(fill: rgb("#51634b"), text(white, [3])), table.cell(fill: rgb("#51634b"), text(white, [Imbue])),
  table.cell(colspan: 2, [#symbol("zY"): Increase characteristic  of self and engaged character by 1 until the end of next round, both suffer 3 strain.]),
  table.cell(colspan: 2, [#symbol("ZY"): Increase characteristic of an engaged character by 1 until the end of next round, critical injury rolls against the target are reduced by 20.]),
  table.cell(colspan: 2, [#symbol("YY"): Increase characteristic by 2.]),
  table.cell(colspan: 2, [#symbol("Y"): Additional round.]),

  columns: (16pt, 1fr),
  table.cell(colspan: 2, [Force Powers]),
  table.cell(fill: rgb("#51634b"), text(white, [3])), table.cell(fill: rgb("#51634b"), text(white, [Misdirect])),
  table.cell(colspan: 2, [#symbol("Y"): Hide a SIL 1 object in short range for 1 round.]),
  table.cell(colspan: 2, [#symbol("Y"): Increase sil.]),
  table.cell(colspan: 2, [#symbol("Y"): Increase range.]),
  table.cell(colspan: 2, [#symbol("Y"): Additional round.]),


  table.cell(fill: rgb("#51634b"), text(white, [4])), table.cell(fill: rgb("#51634b"), text(white, [Seek])),
  table.cell(colspan: 2, [#symbol("YY"): Gain insight into the general location or direction of a person or object.]),
  table.cell(colspan: 2, [Commit #dice("w"): Continue to track target.]),
  table.cell(colspan: 2, [Commit #dice("ww"): Gain pierce equal to cunning plus ranks in Perception against target.]),
  table.cell(colspan: 2, [#symbol("Y"): Additional round.]),

  
  table.cell(fill: rgb("#51634b"), text(white, [4])), table.cell(fill: rgb("#51634b"), text(white, [Protect/Unleash])),
  table.cell(colspan: 2, [Unleash has Damage: 2, Crit: 4, Range: Short, Skill: Discipline (Average), #symbol("a"): Inflict 1 strain, #symbol("t"): Additional target, #symbol("Y"): +1 Damage.]),
  table.cell(colspan: 2, [#symbol("Z"): You or engaged target gains soak equal willpower for 1 round.]),
  table.cell(colspan: 2, [#symbol("Y"): Additional round.]),
  table.cell(colspan: 2, [#symbol("Y"): Increase range.]),
  table.cell(colspan: 2, [#symbol("Y"): +1 defense.]),
/*
  Unleash
Cost 4
Damage 2
Range Short
Average Discipline
A: Inflict 1 strain
Y: +1 Damage
T: Additional target
*/
  
  /*
  table.cell(fill: rgb("#51634b"), text(white, [\*])), table.cell(fill: rgb("#51634b"), text(white, [Warde's Foresight])),
  table.cell(colspan: 2, [#symbol("Y"): Gain insight into what a character within short range is likely to do in the near future.]),
  table.cell(colspan: 2, [#symbol("Y"): Increase range.]),

  // First crystal
  table.cell(colspan: 2, [#symbol("Y"): Add #dice("bb") to checks you make against the target for one round.]),
  table.cell(colspan: 2, [On Initiative check: #symbol("Y"): +#symbol("s") for one round.]),

  // Second crystal
  table.cell(colspan: 2, [#symbol("Y"): Additional round.]),
  table.cell(colspan: 2, [On Initiative check: #symbol("Y"): +#symbol("sa") for one round.]),

  // Third crystal
  table.cell(colspan: 2, [On Initiative check: #symbol("zz"): Make an immediate attack.]),
  table.cell(colspan: 2, [On Initiative check: #symbol("ZZZ"): +#symbol("t") on next check.]),*/
)


#pagebreak()

#table(
  columns: (16pt, 1fr),
  table.cell(colspan: 2, [Force Abilities]),
  table.cell(fill: rgb("#51634b"), text(white, [2])), table.cell(fill: rgb("#51634b"), text(white, [The Force is My Ally])),
  table.cell(colspan: 2, [Once per session suffer 2 strain to perform a force power as a maneuver.]),

  table.cell(fill: rgb("#51634b"), text(white, [2])), table.cell(fill: rgb("#51634b"), text(white, [Once the Learner])),
  table.cell(colspan: 2, [As an action suffer 4 strain to let one ally add your force rating to theirs until the end of the round.]),

  table.cell(fill: rgb("#51634b"), text(white, [2])), table.cell(fill: rgb("#51634b"), text(white, [Now the Master])),
  table.cell(colspan: 2, [Once per session gain any force power that another character in the encounter possesses until the end of the encounter.]),

  table.cell(fill: rgb("#51634b"), text(white, [2])), table.cell(fill: rgb("#51634b"), text(white, [Saber Throw])),
  table.cell(colspan: 2, [Use the Lightsaber skill to make a medium ranged attack. Must spend #symbol("Y") to hit target and #symbol("Y") to have lightsaber return.]),

  table.cell(fill: rgb("#51634b"), text(white, [2])), table.cell(fill: rgb("#51634b"), text(white, [Natural Mystic])),
  table.cell(colspan: 2, [Once per session may re-roll any one Force power check.]),

  table.cell(fill: rgb("#51634b"), text(white, [2])), table.cell(fill: rgb("#51634b"), text(white, [Enhance Brawn])),
  table.cell(colspan: 2, [Commit #dice("w") to increase Brawn by 1]),

  table.cell(fill: rgb("#51634b"), text(white, [2])), table.cell(fill: rgb("#51634b"), text(white, [Enhance Agility])),
  table.cell(colspan: 2, [Commit #dice("w") to increase Agility by 1]),

  table.cell(fill: rgb("#51634b"), text(white, [2])), table.cell(fill: rgb("#51634b"), text(white, [Enhance Intellect])),
  table.cell(colspan: 2, [Commit #dice("w") to increase Intellect by 1]),

  table.cell(fill: rgb("#51634b"), text(white, [2])), table.cell(fill: rgb("#51634b"), text(white, [Enhance Cunning])),
  table.cell(colspan: 2, [Commit #dice("w") to increase Cunning by 1]),

  table.cell(fill: rgb("#51634b"), text(white, [2])), table.cell(fill: rgb("#51634b"), text(white, [Enhance Willpower])),
  table.cell(colspan: 2, [Commit #dice("w") to increase Willpower by 1]),

  table.cell(fill: rgb("#51634b"), text(white, [2])), table.cell(fill: rgb("#51634b"), text(white, [Enhance Presence])),
  table.cell(colspan: 2, [Commit #dice("w") to increase Presence by 1]),

  table.cell(fill: rgb("#51634b"), text(white, [2])), table.cell(fill: rgb("#51634b"), text(white, [Channel Agony])),
  table.cell(colspan: 2, [After rolling #dice("w") May suffer up to 6 wounds, adding #symbol("z") for every 2 wounds suffered]),

  table.cell(fill: rgb("#51634b"), text(white, [1])), table.cell(fill: rgb("#51634b"), text(white, [Reflect])),
  table.cell(colspan: 2, [3 strain: reduce ranged damage by 4]),

  table.cell(fill: rgb("#51634b"), text(white, [1])), table.cell(fill: rgb("#51634b"), text(white, [Improved Reflect])),
  table.cell(colspan: 2, [#symbol("hh") or #symbol("d") on reflected hit changes target within medium range.]),

  table.cell(fill: rgb("#51634b"), text(white, [1])), table.cell(fill: rgb("#51634b"), text(white, [Ataru Striker])),
  table.cell(colspan: 2, [Lightsaber skill checks may use Agility.]),

  table.cell(fill: rgb("#51634b"), text(white, [1])), table.cell(fill: rgb("#51634b"), text(white, [Soresu Defender])),
  table.cell(colspan: 2, [Lightsaber skill checks may use Intellect.]),

  table.cell(fill: rgb("#51634b"), text(white, [1])), table.cell(fill: rgb("#51634b"), text(white, [Shien Expert])),
  table.cell(colspan: 2, [Lightsaber skill checks may use Cunning.]),

  table.cell(fill: rgb("#51634b"), text(white, [1])), table.cell(fill: rgb("#51634b"), text(white, [Niman Disciple])),
  table.cell(colspan: 2, [Lightsaber skill checks may use Willpower.]),

  table.cell(fill: rgb("#51634b"), text(white, [1])), table.cell(fill: rgb("#51634b"), text(white, [Makashi Duelist])),
  table.cell(colspan: 2, [Lightsaber skill checks may use Presence.]),

  table.cell(fill: rgb("#51634b"), text(white, [1])), table.cell(fill: rgb("#51634b"), text(white, [Sense Danger])),
  table.cell(colspan: 2, [Once per session remove #dice("ss") from any check.]),
)

#table(
  columns: (16pt, 1fr),
  table.cell(colspan: 2, [Force Abilities]),
  table.cell(fill: rgb("#51634b"), text(white, [1])), table.cell(fill: rgb("#51634b"), text(white, [Power of Darkness])),
  table.cell(colspan: 2, [Maneuver: once per session recover 2 wounds and 2 strain per Dark Side point in the Destiny pool.]),

  table.cell(fill: rgb("#51634b"), text(white, [1])), table.cell(fill: rgb("#51634b"), text(white, [Uncanny Reactions])),
  table.cell(colspan: 2, [Add #dice("bbb") to Vigilance checks.]),

  table.cell(fill: rgb("#51634b"), text(white, [1])), table.cell(fill: rgb("#51634b"), text(white, [Uncanny Senses])),
  table.cell(colspan: 2, [Add #dice("bb") to Perception checks.]),

  table.cell(fill: rgb("#51634b"), text(white, [1])), table.cell(fill: rgb("#51634b"), text(white, [Juyo Savagery])),
  table.cell(colspan: 2, [Add 10 to critical rolls for each dark side Destiny point in the pool.]),

  table.cell(fill: rgb("#51634b"), text(white, [1])), table.cell(fill: rgb("#51634b"), text(white, [Endure])),
  table.cell(colspan: 2, [Commit #dice("w") to ignore the effects of a critical injury.]),

  table.cell(fill: rgb("#51634b"), text(white, [1])), table.cell(fill: rgb("#51634b"), text(white, [One with the Universe])),
  table.cell(colspan: 2, [Once per session add  #dice("w") equal to ranks in Astrogation.]),
)
