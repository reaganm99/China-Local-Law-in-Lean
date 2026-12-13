import Std

/- 《金华市无偿施救规定》
金华市人民代表大会常务委员会 · 索引公布日 2020-08-12，施行日 2020-09-12
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a60170603a4
-/

namespace LocalLaw.«浙江省».«金华市».«金华市无偿施救规定»

/- 原文
第五条　知道无偿施救情况的单位和个人，依法有义务出庭作证。对无偿施救行为提供合法有效证据予以证明的，有关部门可以对证人予以奖励。
-/

/- 无偿施救证人的奖励资格。对无偿施救行为提供合法有效证据予以证明的，有关部门可以奖励证人。 -/
def mayRewardRescueWitness (lawful valid provesGratuitousRescue : Bool) : Bool :=
  lawful && valid && provesGratuitousRescue

theorem rewardEligibilityOfRescueWitness :
    mayRewardRescueWitness true true true = true := rfl

example : mayRewardRescueWitness true false true = false := rfl
example : mayRewardRescueWitness true true false = false := rfl

/- 原文
第六条　对依法确认为见义勇为的无偿施救人的奖励和保障，适用见义勇为法律法规的相关规定。
市、县（市、区）人民政府应当设立无偿施救专项资金，用于除前款规定外的无偿施救人和证人的奖励，以及对因无偿施救行为造成无偿施救人人身损害不能获得赔偿、补偿部分的补助。具体办法由市、县（市、区）人民政府制定。
-/

/- 无偿施救人人身损害的专项资金补助范围。专项资金用于补助因无偿施救造成无偿施救人人身损害而不能获得赔偿、补偿的部分，按条文第二款的适用范围判断。 -/
def rescueInjuryWithinFundScope
    (withinSecondParagraph injuryCausedByGratuitousRescue hasUncoveredInjury : Bool) : Bool :=
  withinSecondParagraph && injuryCausedByGratuitousRescue && hasUncoveredInjury

theorem fundSubsidyForUncoveredRescueInjury :
    rescueInjuryWithinFundScope true true true = true := rfl

example : rescueInjuryWithinFundScope true true false = false := rfl
example : rescueInjuryWithinFundScope false true true = false := rfl

end LocalLaw.«浙江省».«金华市».«金华市无偿施救规定»


/- 《金华市无偿施救规定》
金华市人民代表大会常务委员会 · 索引公布日 2020-08-12，施行日 2020-09-12
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a60170603a4
-/

namespace LocalLaw.«浙江省».«金华市».«金华市无偿施救规定».Extra4

/- 原文
第四条　无偿施救人因实施紧急救助行为造成受助人损害的，依法不承担民事责任。
-/

/- 紧急无偿施救的民事责任。无偿施救人因紧急救助行为造成受助人损害时依法免负民事责任。 -/
def civilImmunityUnderArticle4 (gratuitous emergency causedRecipientHarm : Bool) : Bool :=
  gratuitous && emergency && causedRecipientHarm

theorem immunityInEmergencyRequiresGratuitousAid (gratuitous : Bool) :
    civilImmunityUnderArticle4 gratuitous true true = gratuitous := by
  cases gratuitous <;> rfl

example : civilImmunityUnderArticle4 true true true = true := by decide
example : civilImmunityUnderArticle4 true false true = false := by decide

end LocalLaw.«浙江省».«金华市».«金华市无偿施救规定».Extra4
