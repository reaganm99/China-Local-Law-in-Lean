import Std

/- 《浙江省海域使用管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2017-09-30，施行日 2017-09-30
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
-/

namespace LocalLaw.«浙江省».«本级».«浙江省海域使用管理条例»

/- 原文
第二十八条　需要同时占用海域和土地的用海用地项目，相应的海域和土地尚未确定使用权人的，该海域使用权和土地使用权的主体和期限应当一致。
-/

/- 海域与土地使用权一致要求。项目必须同时占用海域和土地且两者尚未确定使用权人时，要求两项权利主体和期限均一致 -/
def jointUseConsistency (usesBoth seaNoHolder landNoHolder : Bool)
    (seaHolder landHolder seaTerm landTerm : Nat) : Prop :=
  (usesBoth = true ∧ seaNoHolder = true ∧ landNoHolder = true) →
    seaHolder = landHolder ∧ seaTerm = landTerm

theorem differentTermsFail (holder seaTerm landTerm : Nat) (h : seaTerm ≠ landTerm) :
    ¬ jointUseConsistency true true true holder holder seaTerm landTerm := by
  intro compliance
  exact h (compliance ⟨rfl, rfl, rfl⟩).2

example : jointUseConsistency true true true 1 1 8 8 := by
  intro _
  exact ⟨rfl, rfl⟩

example : ¬ jointUseConsistency true true true 1 1 8 9 :=
  differentTermsFail 1 8 9 (by decide)

/- 原文
第三十七条　填海形成土地的使用权期限为海域使用权期限的剩余期限。剩余期限超过法律、法规规定的土地使用权最高期限的，填海形成土地的使用权期限按照法律、法规规定的最高期限确定。
-/

/- 填海形成土地的使用权期限。取海域使用权剩余期限与法定土地使用权最高期限的较小值，两个期限使用相同单位 -/
def reclaimedLandTerm (remaining maximum : Nat) : Nat := min remaining maximum

theorem termCappedWhenExceeded (remaining maximum : Nat) (h : maximum < remaining) :
    reclaimedLandTerm remaining maximum = maximum :=
  Nat.min_eq_right (Nat.le_of_lt h)

example : reclaimedLandTerm 30 20 = 20 := by decide
example : reclaimedLandTerm 10 20 ≠ 20 := by decide

end LocalLaw.«浙江省».«本级».«浙江省海域使用管理条例»
