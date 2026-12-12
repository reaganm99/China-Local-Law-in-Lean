import Std

/- 《杭州钱塘新区条例》
杭州市人民代表大会常务委员会 · 索引公布日 2023-06-02，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900a7869238de
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州钱塘新区条例»

/- 原文
第九条　建立鼓励改革创新的容错免责机制。在钱塘新区开展的改革创新出现失误或者未能实现预期目标，但是符合国家和省确定的改革方向，未违反法律、法规的禁止性、义务性规定，决策程序符合法律、法规规定，勤勉尽责，未谋取私利或者损害公共利益，主动挽回损失、消除不良影响或者有效阻止危害结果发生的，对有关单位和个人不作负面评价，免除其相关责任。
-/

/- 新区改革创新容错免责。新区改革创新出现失误或未达预期时，须同时符合改革方向、法规和程序，勤勉尽责，无谋私或损害公共利益，并具有至少一项法定补救情形 -/
structure ReformReview where
  innovationInNewArea : Bool
  mistake : Bool
  missedExpectedGoal : Bool
  followsNationalAndProvincialDirection : Bool
  observesStatutoryProhibitionsAndDuties : Bool
  lawfulDecisionProcedure : Bool
  diligent : Bool
  soughtPrivateBenefit : Bool
  harmedPublicInterest : Bool
  activelyRecoveredLoss : Bool
  removedAdverseEffects : Bool
  effectivelyPreventedHarm : Bool

def exemptionApplies (review : ReformReview) : Bool :=
  review.innovationInNewArea && (review.mistake || review.missedExpectedGoal) &&
    review.followsNationalAndProvincialDirection &&
    review.observesStatutoryProhibitionsAndDuties && review.lawfulDecisionProcedure &&
    review.diligent && !review.soughtPrivateBenefit && !review.harmedPublicInterest &&
    (review.activelyRecoveredLoss || review.removedAdverseEffects ||
      review.effectivelyPreventedHarm)

theorem remedialActionRequired (review : ReformReview)
    (noRecovery : review.activelyRecoveredLoss = false)
    (noRemoval : review.removedAdverseEffects = false)
    (noPrevention : review.effectivelyPreventedHarm = false) :
    exemptionApplies review = false := by
  simp [exemptionApplies, noRecovery, noRemoval, noPrevention]

example : exemptionApplies
    ⟨true, true, false, true, true, true, true, false, false, false, true, false⟩ = true := rfl
example : exemptionApplies
    ⟨true, false, true, true, true, true, true, false, false, false, false, true⟩ = true := rfl
example : exemptionApplies
    ⟨true, true, false, true, true, true, true, false, true, true, false, false⟩ = false := rfl

/- 原文
第二十三条　钱塘新区管委会应当创新选人用人和绩效激励机制，可以依法实行年薪制、协议工资制等薪酬制度；按照省、市有关规定建立健全政府雇员管理制度；法律、行政法规和省的地方性法规另有规定的除外。
-/

/- 政府雇员管理制度的例外。管委会按省、市有关规定建立健全政府雇员管理制度，法律、行政法规或者省的地方性法规另有规定时适用例外 -/
def ordinaryEmployeeManagementRoute
    (hasApplicableProvincialOrMunicipalRules lawProvidesOtherwise
      administrativeRegulationProvidesOtherwise
      provincialLocalLegislationProvidesOtherwise : Bool) : Bool :=
  hasApplicableProvincialOrMunicipalRules &&
    !(lawProvidesOtherwise || administrativeRegulationProvidesOtherwise ||
      provincialLocalLegislationProvidesOtherwise)

theorem provincialLegislationOverridesGeneralRoute
    (hasRules lawException administrativeException : Bool) :
    ordinaryEmployeeManagementRoute hasRules lawException administrativeException true = false := by
  simp [ordinaryEmployeeManagementRoute]

example : ordinaryEmployeeManagementRoute true false false false = true := rfl
example : ordinaryEmployeeManagementRoute true false true false = false := rfl
example : ordinaryEmployeeManagementRoute true true false false = false := rfl

end LocalLaw.«浙江省».«杭州市».«杭州钱塘新区条例»
