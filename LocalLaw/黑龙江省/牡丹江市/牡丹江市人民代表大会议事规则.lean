import Std

/- 《牡丹江市人民代表大会议事规则》
牡丹江市人民代表大会 · 索引公布日 2026-03-20，施行日 2026-03-20
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
-/

namespace LocalLaw.«黑龙江省».«牡丹江市».«牡丹江市人民代表大会议事规则»

/- 原文
第四十条　本市国民经济和社会发展计划、市级预算经市人民代表大会批准后，在执行过程中必须作部分调整的，市人民政府应当将调整方案提请市人民代表大会常务委员会审查和批准。
-/

/- 计划、预算执行中的部分调整。经市人民代表大会批准的计划或市级预算在执行中必须部分调整时，市政府应提请市人大常委会审查和批准。 -/
def adjustmentReferralRequired (assemblyApproved executing partialAdjustmentNecessary : Bool) : Bool :=
  assemblyApproved && executing && partialAdjustmentNecessary

theorem adjustmentReferralRequired_iff (assemblyApproved executing partialAdjustmentNecessary : Bool) :
    adjustmentReferralRequired assemblyApproved executing partialAdjustmentNecessary = true ↔
      assemblyApproved = true ∧ executing = true ∧ partialAdjustmentNecessary = true := by
  cases assemblyApproved <;> cases executing <;> cases partialAdjustmentNecessary <;> decide

example : adjustmentReferralRequired true true true = true := by decide
example : adjustmentReferralRequired true true false = false := by decide

end LocalLaw.«黑龙江省».«牡丹江市».«牡丹江市人民代表大会议事规则»
