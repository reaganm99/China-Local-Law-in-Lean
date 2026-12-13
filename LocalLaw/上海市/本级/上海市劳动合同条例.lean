import Std

/- 《上海市劳动合同条例》
上海市人民代表大会常务委员会 · 索引公布日 2001-11-15
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
-/

namespace LocalLaw.«上海市».«本级».«上海市劳动合同条例»

/- 原文
第三十六条　用人单位单方面解除职工劳动合同时，应当事先将理由通知工会，工会认为用人单位违反法律、法规和有关合同，要求重新研究处理时，用人单位应当研究工会的意见，并将处理结果书面通知工会。
-/

/- 单方解除的工会程序。单方解除前须告知理由。工会认为违反规定并要求重新研究处理时，须研究意见并书面反馈处理结果。 -/
def unionProcedureMet (unilateral reasonsGivenInAdvance unionAllegesViolation
    unionRequestsReview opinionConsidered writtenResult : Bool) : Prop :=
  unilateral = true → reasonsGivenInAdvance = true ∧
    (unionAllegesViolation = true → unionRequestsReview = true →
      opinionConsidered = true ∧ writtenResult = true)

theorem missingWrittenResultFailsAfterUnionRequest (reasonsGivenInAdvance opinionConsidered : Bool) :
    ¬ unionProcedureMet true reasonsGivenInAdvance true true opinionConsidered false := by
  intro h
  have result := ((h rfl).2 rfl rfl).2
  cases result

example : unionProcedureMet true true true true true true := by
  intro _
  exact ⟨rfl, fun _ _ => ⟨rfl, rfl⟩⟩
example : ¬ unionProcedureMet true true true true true false :=
  missingWrittenResultFailsAfterUnionRequest true true

/- 原文
第三十八条　劳动者患职业病或者因工负伤，被确认为完全或者大部分丧失劳动能力的，用人单位不得终止劳动合同，但经劳动合同当事人协商一致，并且用人单位按照规定支付伤残就业补助金的，劳动合同也可以终止。
-/

/- 职业病或因工负伤后的终止限制。因职业病或因工负伤被确认为完全或大部分丧失劳动能力的，终止须同时满足协商一致及依规支付伤残就业补助金。 -/
def protectedTerminationBar (occupationalDisease workInjury substantialCapacityLoss agreed
    subsidyPaid : Bool) : Bool :=
  (occupationalDisease || workInjury) && substantialCapacityLoss && !(agreed && subsidyPaid)

theorem unpaidSubsidyBarsProtectedTermination (occupationalDisease workInjury agreed : Bool)
    (h : (occupationalDisease || workInjury) = true) :
    protectedTerminationBar occupationalDisease workInjury true agreed false = true := by
  cases agreed <;> simp [protectedTerminationBar, h]

example : protectedTerminationBar true false true true false = true := by decide
example : protectedTerminationBar false true true true true = false := by decide

/- 原文
第四十四条　用人单位根据本条例第三十二条第一款第（一）项的规定解除劳动合同的，除按规定给予经济补偿外，还应当给予不低于劳动者本人六个月工资收入的医疗补助费。
-/

/- 指定解除事由的医疗补助费。依第三十二条第一款第一项解除时，医疗补助费不得低于本人六个月工资收入，且另行给予经济补偿。此处只建模医疗补助费最低金额，以相同货币单位计。 -/
def medicalAllowanceMinimumMet (specifiedTermination : Bool)
    (sixMonthsWages allowance : Nat) : Prop :=
  specifiedTermination = true → sixMonthsWages ≤ allowance

theorem belowSixMonthsFailsAllowanceMinimum (sixMonthsWages allowance : Nat)
    (h : allowance < sixMonthsWages) :
    ¬ medicalAllowanceMinimumMet true sixMonthsWages allowance := by
  intro meets
  exact Nat.not_le_of_lt h (meets rfl)

example : medicalAllowanceMinimumMet true 36000 36000 := by
  intro _
  decide
example : ¬ medicalAllowanceMinimumMet true 36000 35999 :=
  belowSixMonthsFailsAllowanceMinimum 36000 35999 (by decide)

end LocalLaw.«上海市».«本级».«上海市劳动合同条例»
