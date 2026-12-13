import Std

/- 《太原市森林防火条例》
太原市人民代表大会常务委员会 · 施行日 2015-01-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
-/

namespace LocalLaw.«山西省».«太原市».«太原市森林防火条例»

/- 原文
第七条　市、县（市、区）人民政府应当对在森林防火工作中作出突出成绩的单位和个人给予表彰和奖励。
-/

/- 表彰奖励条件。分别核实市或县（市、区）政府的表彰和奖励。
同一对象、同一事迹及管辖关系由外部核实，未达到本条条件不推断其他奖励依据。 -/
inductive Contributor where
  | unit | person

inductive AwardAuthority where
  | city | countyLevel | other

inductive AwardResult where
  | outside | noTrigger | missingBoth | missingAward | missingCommendation | complete

def reviewAward (org : AwardAuthority) (subject : Contributor)
    (inForestPrevention outstanding : Bool) (honoured rewarded : Contributor → Bool) : AwardResult :=
  match org with
  | .other => .outside
  | .city | .countyLevel =>
    if inForestPrevention && outstanding then
      match honoured subject, rewarded subject with
      | true, true => .complete
      | true, false => .missingAward
      | false, true => .missingCommendation
      | false, false => .missingBoth
    else .noTrigger

theorem commendationAloneInsufficient (who : Contributor)
    (honoured rewarded : Contributor → Bool) (h : honoured who = true) (r : rewarded who = false) :
    reviewAward .city who true true honoured rewarded = .missingAward ∧
    reviewAward .countyLevel who true true honoured rewarded = .missingAward := by
  simp [reviewAward, h, r]

example : reviewAward .city .person true true (fun _ => true) (fun _ => true) = .complete := rfl
example : reviewAward .countyLevel .unit true true (fun _ => false) (fun _ => true) =
    .missingCommendation := rfl
example : reviewAward .city .person false true (fun _ => true) (fun _ => true) = .noTrigger := rfl
example : reviewAward .other .unit true true (fun _ => true) (fun _ => true) = .outside := rfl

/- 原文
第三十条　森林防火实行市、县（市、区）、乡（镇）、村及森林经营单位联防责任制度。
森林防火工作涉及两个以上行政区域的，有关地方人民政府应当建立森林防火联防机制，确定联防区域，互通防火信息，并加强监督检查。
乡（镇）人民政府应当与属地森林经营单位建立森林防火联防机制。
-/

/- 跨行政区域森林防火联防。森林防火工作涉及两个以上行政区域时，有关地方人民政府应建立联防机制 -/
def crossRegionMechanismRequired (regionCount : Nat) : Bool :=
  decide (2 ≤ regionCount)

theorem twoRegionsTriggerJointMechanism :
    crossRegionMechanismRequired 2 = true := by decide

example : crossRegionMechanismRequired 3 = true := by decide
example : crossRegionMechanismRequired 1 = false := by decide

end LocalLaw.«山西省».«太原市».«太原市森林防火条例»
