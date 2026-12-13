import Std

/- 《衡水市养犬管理条例》
衡水市人民代表大会常务委员会 · 索引公布日 2021-12-03，施行日 2021-12-03
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
-/

namespace LocalLaw.«河北省».«衡水市».«衡水市养犬管理条例»

/- 原文
第九条　任何单位和个人对于违法养犬行为，有权进行劝阻、举报和投诉。
养犬管理相关部门应当公布举报、投诉电话，及时登记和处理举报、投诉信息，并为举报人、投诉人保密。
-/

/- 违法养犬举报、投诉保密。养犬管理相关部门应为举报人和投诉人保密 -/
def confidentialityRequired (unlawfulDogKeeping report complaint : Bool) : Bool :=
  unlawfulDogKeeping && (report || complaint)

theorem reportOrComplaintRequiresConfidentiality (report complaint : Bool) :
    confidentialityRequired true report complaint = (report || complaint) := rfl

example : confidentialityRequired true true false = true := rfl
example : confidentialityRequired true false true = true := rfl
example : confidentialityRequired true false false = false := rfl

/- 原文
第四十一条　违反本条例规定，养犬人受到三次以上行政处罚或者具有违法饲养大型犬、烈性犬并伤害他人情形的，对违法行为人五年内不予办理养犬登记。
-/

/- 五年内养犬登记限制。条例所涉行政处罚达到三次，或违法饲养大型犬、烈性犬并伤害他人，触发五年内不予登记 -/
def registrationBar (penalties elapsedYears : Nat)
    (unlawfullyKeptLargeOrFierceDog harmedAnother : Bool) : Prop :=
  elapsedYears < 5 ∧
    (3 ≤ penalties ∨ (unlawfullyKeptLargeOrFierceDog = true ∧ harmedAnother = true))

theorem injuryGroundIndependentOfPenaltyCount (penalties elapsedYears : Nat)
    (withinPeriod : elapsedYears < 5) :
    registrationBar penalties elapsedYears true true :=
  ⟨withinPeriod, Or.inr ⟨rfl, rfl⟩⟩

example : registrationBar 3 4 false false := by
  unfold registrationBar
  decide

example : ¬ registrationBar 2 4 true false := by
  unfold registrationBar
  decide

example : ¬ registrationBar 3 5 true true := by
  unfold registrationBar
  decide

end LocalLaw.«河北省».«衡水市».«衡水市养犬管理条例»
