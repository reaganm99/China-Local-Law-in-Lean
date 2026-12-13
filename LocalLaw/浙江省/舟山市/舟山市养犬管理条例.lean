import Std

/- 《舟山市养犬管理条例》
舟山市人民代表大会常务委员会 · 索引公布日 2024-06-15，施行日 2024-06-15
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
-/

namespace LocalLaw.«浙江省».«舟山市».«舟山市养犬管理条例»

/- 原文
第三十七条　违反本条例第十三条规定，饲养犬只超过限养数量的，由公安机关责令限期改正，每超养一只处一千元罚款；逾期未改正的，没收超养犬只。
-/

/- 首句。违反第十三条规定超养犬只的，每超养一只处一千元罚款 -/
def overLimitFine (excessDogs : Nat) : Nat :=
  excessDogs * 1000

theorem overLimitFineSucc (excessDogs : Nat) :
    overLimitFine (Nat.succ excessDogs) = overLimitFine excessDogs + 1000 := by
  simp [overLimitFine, Nat.succ_mul]

example : overLimitFine 2 = 2000 := by decide
example : overLimitFine 3 ≠ 2000 := by decide

/- 原文
第四十六条　违反本条例规定，养犬人一年内受到三次以上处罚，自最后一次行政处罚作出之日起三年内不予办理犬只准养登记。
违反本条例规定，养犬人未有效约束犬只，致使犬只伤害他人两次以上或者一次伤害两人以上的，由公安机关没收犬只，三年内不予办理犬只准养登记。
-/

/- 第一款。违反条例的养犬人一年内受到三次以上处罚，自最后一次处罚作出之日起三年内不予办理犬只准养登记 -/
def penaltyRegistrationBar (penaltiesWithinYear : Nat) (inThreeYearPeriod : Prop) : Prop :=
  3 ≤ penaltiesWithinYear ∧ inThreeYearPeriod

theorem penaltyRegistrationBarThreshold (inThreeYearPeriod : Prop) :
    (∀ penaltiesWithinYear, penaltiesWithinYear < 3 →
      ¬ penaltyRegistrationBar penaltiesWithinYear inThreeYearPeriod) ∧
      (penaltyRegistrationBar 3 inThreeYearPeriod ↔ inThreeYearPeriod) := by
  constructor
  · intro penaltiesWithinYear belowThreshold barred
    exact (Nat.not_le_of_lt belowThreshold) barred.1
  · simp [penaltyRegistrationBar]

example : penaltyRegistrationBar 3 True := by
  unfold penaltyRegistrationBar
  decide

example : ¬ penaltyRegistrationBar 2 True := by
  unfold penaltyRegistrationBar
  decide

example : ¬ penaltyRegistrationBar 4 False := by
  unfold penaltyRegistrationBar
  decide

end LocalLaw.«浙江省».«舟山市».«舟山市养犬管理条例»


/- 《舟山市养犬管理条例》
舟山市人民代表大会常务委员会 · 索引公布日 2024-06-15，施行日 2024-06-15
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
-/

namespace LocalLaw.«浙江省».«舟山市».«舟山市养犬管理条例».Extra11

/- 原文
第十一条　重点管理区内实行犬只狂犬病免疫和犬只准养登记制度。未经狂犬病免疫和准养登记，任何单位和个人不得饲养犬只。
一般管理区内实行犬只狂犬病免疫制度。
-/

/- 分区免疫与登记制度。重点管理区养犬须满足既有免疫和准养登记，一般管理区实行免疫制度 -/
inductive DogManagementZone where
  | priority | general
def dogRequirementsMet (zone : DogManagementZone) (immunized registered : Bool) : Bool :=
  match zone with
  | .priority => immunized && registered
  | .general => immunized
theorem dogZoneRequirements (i r : Bool) :
    (dogRequirementsMet .priority i r = true ↔ i = true ∧ r = true) ∧
    (dogRequirementsMet .general i r = true ↔ i = true) := by
  cases i <;> cases r <;> decide
example : dogRequirementsMet .general true false = true := rfl
example : dogRequirementsMet .priority true false = false := rfl

end LocalLaw.«浙江省».«舟山市».«舟山市养犬管理条例».Extra11
