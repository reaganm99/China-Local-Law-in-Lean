import Std

/- 《杭州市企业工资集体协商条例》
杭州市人民代表大会常务委员会 · 索引公布日 2014-04-11
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市企业工资集体协商条例»

/- 原文
第十条　实行计件工资制的企业,应当通过协商确定劳动定额和计件单价标准。
协商确定的劳动定额标准，应当是本企业同岗位百分之九十以上的职工在法定工作时间内、正常劳动条件下能够完成的工作量。
-/

/- 第十条 计件工资制下的劳动定额和计件单价。两项标准均须经协商确定，且在法定工作时间和正常劳动条件下能够完成定额的同岗位职工至少占九成 -/
def pieceRateCompliant (quotaNegotiated priceNegotiated : Bool)
    (eligible samePosition : Nat) : Prop :=
  quotaNegotiated = true ∧ priceNegotiated = true ∧
    0 < samePosition ∧ eligible ≤ samePosition ∧ 9 * samePosition ≤ 10 * eligible

theorem quota_at_ninety_percent (groups : Nat) (positive : 0 < groups) :
    pieceRateCompliant true true (9 * groups) (10 * groups) := by
  refine ⟨rfl, rfl, by omega, by omega, ?_⟩
  rw [← Nat.mul_assoc, ← Nat.mul_assoc]
  exact Nat.le_refl _

example : pieceRateCompliant true true 90 100 := by
  unfold pieceRateCompliant
  decide

example : ¬ pieceRateCompliant true true 89 100 := by
  unfold pieceRateCompliant
  decide

example : ¬ pieceRateCompliant true false 90 100 := by
  unfold pieceRateCompliant
  decide

/- 原文
第十七条　工资集体协商双方首席代表可以书面委托本企业以外的工资集体协商指导员等其他具有专业知识的人员担任协商代表，但受委托的人数不得超过本方协商代表的三分之一。
-/

/- 第十七条 外部专业人员担任协商代表。首席代表须以书面形式委托具专业知识的企业外人员，且受委托人数不得超过本方代表总数三分之一 -/
def externalDelegationAllowed (byChief written externalProfessional : Bool)
    (delegated total : Nat) : Prop :=
  byChief = true ∧ written = true ∧ externalProfessional = true ∧
    3 * delegated ≤ total

theorem external_delegate_requires_three {delegated total : Nat}
    (positive : 0 < delegated)
    (allowed : externalDelegationAllowed true true true delegated total) :
    3 ≤ total := by
  have limit := allowed.2.2.2
  omega

example : externalDelegationAllowed true true true 2 6 := by
  unfold externalDelegationAllowed
  decide

example : ¬ externalDelegationAllowed true true true 2 5 := by
  unfold externalDelegationAllowed
  decide

example : ¬ externalDelegationAllowed true false true 1 3 := by
  unfold externalDelegationAllowed
  decide

end LocalLaw.«浙江省».«杭州市».«杭州市企业工资集体协商条例»
