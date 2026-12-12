import Std

/- 《连云港市石刻保护条例》
连云港市人民代表大会常务委员会 · 索引公布日 2021-12-13，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a9d47c527cd
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港市石刻保护条例»

/- 原文
第十四条　列入全国重点文物保护单位和省级文物保护单位的石刻应当重点保护，市、县（区）文物行政主管部门应当按照公布的保护规划严格落实保护措施。
-/

/- 重点保护范围。全国重点或省级文物保护单位的石刻受到重点保护，并由市、县（区）文物行政主管部门按公布规划落实保护措施 -/
def focusedProtection (stoneCarving nationalListing provincialListing : Bool) : Bool :=
  stoneCarving && (nationalListing || provincialListing)

theorem provincialListingTriggersFocusedProtection (nationalListing : Bool) :
    focusedProtection true nationalListing true = true := by
  cases nationalListing <;> rfl

example : focusedProtection true true false = true := by decide
example : focusedProtection true false false = false := by decide
example : focusedProtection false true true = false := by decide

/- 原文
第十九条　禁止对石刻实施下列损坏行为:
（一）刻划、攀爬、打砸石刻；
（二）在石刻上新刻造像、符号、文字；
（三）复制、拓印石刻造成石刻损坏；
（四）其他损坏石刻的行为。
-/

/- 损坏行为的禁止。刻划、攀爬、打砸和新刻属于明列禁止行为，复制或拓印在造成损坏时属于禁止行为 -/
def prohibitedDamage (scratchClimbOrSmash newEngraving reproducingOrRubbing
    damageFromReproduction otherDamage : Bool) : Bool :=
  scratchClimbOrSmash || newEngraving || (reproducingOrRubbing && damageFromReproduction) ||
    otherDamage

theorem nondamagingReproductionAloneDoesNotTriggerProhibition :
    prohibitedDamage false false true false false = false := rfl

example : prohibitedDamage false false true true false = true := by decide
example : prohibitedDamage false false true false false = false := by decide
example : prohibitedDamage false true false false false = true := by decide

end LocalLaw.«江苏省».«连云港市».«连云港市石刻保护条例»
