import Std

/- 《江苏省工资支付条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-05-27，施行日 2026-05-27
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
-/

namespace LocalLaw.«江苏省».«本级».«江苏省工资支付条例»

/- 原文
第十一条　实行计件工资制的，用人单位确定、调整劳动定额或者计件报酬标准应当遵循科学合理的原则；确定、调整的劳动定额应当使本单位同岗位百分之九十以上劳动者在法定工作时间内能够完成。
-/

/- 计件工资制下劳动定额的可完成比例。以同岗位劳动者总人数和在法定工作时间内能够完成定额的人数，检查百分之九十的下限。 -/
def pieceworkQuotaMeetsThreshold (workers ableToFinish : Nat) : Bool :=
  decide (0 < workers ∧ ableToFinish ≤ workers ∧ 90 * workers ≤ 100 * ableToFinish)

theorem pieceworkQuotaAcceptsExactThreshold (workers ableToFinish : Nat)
    (hWorkers : 0 < workers) (hCount : ableToFinish ≤ workers)
    (hExact : 100 * ableToFinish = 90 * workers) :
    pieceworkQuotaMeetsThreshold workers ableToFinish = true := by
  unfold pieceworkQuotaMeetsThreshold
  exact decide_eq_true ⟨hWorkers, hCount, Nat.le_of_eq hExact.symm⟩

example : pieceworkQuotaMeetsThreshold 10 9 = true := by decide
example : pieceworkQuotaMeetsThreshold 100 89 = false := by decide

/- 原文
第三十七条　用人单位按照劳动合同约定或者经与劳动者协商一致指派劳动者到其他单位（以下称实际用人单位）工作，实际用人单位克扣、无故拖欠劳动者工资的，由用人单位承担对劳动者的义务，实际用人单位承担连带责任。
-/

/- 指派到其他单位工作的欠薪责任。指派有劳动合同约定或经劳动者同意，且实际用人单位克扣或无故拖欠工资时，原用人单位承担义务，实际用人单位承担连带责任。 -/
def wageAssignmentLiability
    (contractAgreed workerConsented withheldWages delayedWithoutCause : Bool) :
    Bool × Bool :=
  let applies := (contractAgreed || workerConsented) &&
    (withheldWages || delayedWithoutCause)
  (applies, applies)

theorem wageAssignmentLiabilityForContractualAssignment (workerConsented withheldWages : Bool) :
    wageAssignmentLiability true workerConsented withheldWages true = (true, true) := by
  cases withheldWages <;> rfl

example : wageAssignmentLiability false true true false = (true, true) := by decide
example : wageAssignmentLiability false false true true = (false, false) := by decide
example : wageAssignmentLiability true false false false = (false, false) := by decide

end LocalLaw.«江苏省».«本级».«江苏省工资支付条例»
