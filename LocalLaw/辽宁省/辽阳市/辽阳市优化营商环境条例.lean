import Std

/- 《辽阳市优化营商环境条例》
辽阳市人民代表大会常务委员会 · 索引公布日 2018-02-01，施行日 2018-02-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164833b538a0185
-/

namespace LocalLaw.«辽宁省».«辽阳市».«辽阳市优化营商环境条例»

/- 原文
第九条　各类市场主体有权获取与其生产经营和生活相关的政府信息，政府有关部门应当依法提供，除法律另有规定外，不得收取任何费用。
-/

/- 相关政府信息提供的收费例外。有关部门依法向市场主体提供相关政府信息，除法律另有规定外不得收费 -/
def businessInformationFeeProhibited
    (marketParticipant relevantInformation legallyDisclosable lawProvidesOtherwise : Bool) :
    Bool :=
  marketParticipant && relevantInformation && legallyDisclosable && !lawProvidesOtherwise

theorem coveredDisclosureWithoutExceptionIsFree (lawProvidesOtherwise : Bool) :
    businessInformationFeeProhibited true true true lawProvidesOtherwise =
      !lawProvidesOtherwise := by
  cases lawProvidesOtherwise <;> decide

example : businessInformationFeeProhibited true true true false = true := by decide
example : businessInformationFeeProhibited true true true true = false := by decide

/- 原文
第二十三条　各级政府机关和有关部门、单位的工作人员违反本条例规定，受到通报批评、停职检查、调离工作岗位责任追究的，取消当年评先评优资格;受到引咎辞职、责令辞职、免职责任追究的，年度考核评为不称职，一年内不得重新担任与其原任职务相当的领导职务。
-/

/- 工作人员两类责任追究后果。通报批评、停职检查和调离岗位对应取消当年评先评优资格，引咎辞职、责令辞职和免职对应年度考核不称职及一年内限制重新任同等领导职务 -/
inductive StaffAccountability where
  | publicCriticism | suspensionForReview | reassignment
  | voluntaryResignation | orderedResignation | removal | other

inductive StaffConsequence where
  | losesAnnualRecognitionEligibility | unsatisfactoryAnnualAssessment
  | equivalentLeadershipBarForOneYear
  deriving DecidableEq

def staffConsequences (measure : StaffAccountability) : List StaffConsequence :=
  match measure with
  | .publicCriticism | .suspensionForReview | .reassignment =>
    [.losesAnnualRecognitionEligibility]
  | .voluntaryResignation | .orderedResignation | .removal =>
    [.unsatisfactoryAnnualAssessment, .equivalentLeadershipBarForOneYear]
  | .other => []

theorem orderedResignationAppliesBothConsequences :
    .unsatisfactoryAnnualAssessment ∈ staffConsequences .orderedResignation ∧
      .equivalentLeadershipBarForOneYear ∈ staffConsequences .orderedResignation := by
  decide

example : staffConsequences .publicCriticism = [.losesAnnualRecognitionEligibility] := by decide
example : .equivalentLeadershipBarForOneYear ∉ staffConsequences .reassignment := by decide

end LocalLaw.«辽宁省».«辽阳市».«辽阳市优化营商环境条例»
