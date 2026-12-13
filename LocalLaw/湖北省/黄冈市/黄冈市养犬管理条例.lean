import Std

/- 《黄冈市养犬管理条例》
黄冈市人民代表大会常务委员会 · 索引公布日 2023-12-14，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf72d378a1557
-/

namespace LocalLaw.«湖北省».«黄冈市».«黄冈市养犬管理条例»

/- 原文
第十四条　养犬登记证有效期限为一年。养犬人应当在养犬登记证有效期届满前三十日内，向公安机关申请办理延续登记，未办理的，注销养犬登记证。
-/

/- 养犬登记延续申请。以尚未届满且距届满一至三十日表示届满前的申请窗口。 -/
def Art14Window (daysBeforeExpiry : Nat) : Prop :=
  1 ≤ daysBeforeExpiry ∧ daysBeforeExpiry ≤ 30

theorem renewal_outside_thirty_days (days : Nat) (early : 31 ≤ days) :
    ¬ Art14Window days := by
  unfold Art14Window
  omega

example : Art14Window 30 := by unfold Art14Window; decide
example : ¬ Art14Window 0 := by unfold Art14Window; decide

/- 原文
第二十七条　重点管理区内，养犬人因违反本条例规定，在两年内累计受到行政处罚三次以上或者具有违法饲养禁养犬只并伤害他人情形的，三年内不予办理养犬登记。
-/

/- 重点管理区的养犬登记限制。三年内，重点管理区内两年累计因违反条例受罚至少三次，或违法饲养禁养犬只并伤害他人，触发登记限制。 -/
def Art27Bar (keyArea withinThreeYears : Bool) (penaltiesInTwoYears : Nat)
    (unlawfulProhibitedDog injuredOther : Bool) : Bool :=
  keyArea && withinThreeYears &&
    (decide (3 ≤ penaltiesInTwoYears) || (unlawfulProhibitedDog && injuredOther))

theorem two_penalties_without_injury (keyArea withinThreeYears unlawfulDog : Bool) :
    Art27Bar keyArea withinThreeYears 2 unlawfulDog false = false := by
  cases keyArea <;> cases withinThreeYears <;> cases unlawfulDog <;> decide

example : Art27Bar true true 3 false false = true := by decide
example : Art27Bar true true 0 true true = true := by decide
example : Art27Bar false true 3 true true = false := by decide

end LocalLaw.«湖北省».«黄冈市».«黄冈市养犬管理条例»


/- 《黄冈市养犬管理条例》
黄冈市人民代表大会常务委员会 · 索引公布日 2023-12-14，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf72d378a1557
-/

namespace LocalLaw.«湖北省».«黄冈市».«黄冈市养犬管理条例».Extra20

/- 原文
第二十条　一般管理区内提倡拴养犬只，因狂犬病免疫接种、诊疗等原因确需携犬外出的，为犬只束犬链（绳）、戴嘴套或者将其装入犬袋（笼）。
-/

/- 一般管理区的拴养倡导和携犬外出防护义务的适用条件，节选建模。一般管理区内适用拴养倡导。防护义务以处在一般管理区并因相关原因确需携犬外出为条件。 -/
inductive DogManagementArea where
  | general
  | other

inductive DogOutingReason where
  | rabiesImmunization
  | veterinaryCare
  | comparableReason
  | unrelatedReason

def tetheringEncouraged : DogManagementArea → Bool
  | .general => true
  | .other => false

def qualifyingDogOutingReason : DogOutingReason → Bool
  | .rabiesImmunization | .veterinaryCare | .comparableReason => true
  | .unrelatedReason => false

def outingPrecautionsApply
    (area : DogManagementArea) (reason : DogOutingReason) (necessary : Bool) : Bool :=
  tetheringEncouraged area && qualifyingDogOutingReason reason && necessary

theorem necessary_diagnosis_outing_triggers_precautions :
    outingPrecautionsApply .general .veterinaryCare true = true := rfl

example : tetheringEncouraged .general = true := rfl
example : tetheringEncouraged .other = false := rfl
example : outingPrecautionsApply .general .rabiesImmunization true = true := rfl
example : outingPrecautionsApply .general .veterinaryCare false = false := rfl
example : outingPrecautionsApply .general .unrelatedReason true = false := rfl
example : outingPrecautionsApply .other .veterinaryCare true = false := rfl

end LocalLaw.«湖北省».«黄冈市».«黄冈市养犬管理条例».Extra20
