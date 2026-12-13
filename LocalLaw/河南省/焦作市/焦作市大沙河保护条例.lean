import Std

/- 《焦作市大沙河保护条例》
焦作市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
-/

namespace LocalLaw.«河南省».«焦作市».«焦作市大沙河保护条例»

/- 原文
第二十八条　市、沿河县（区）农业农村部门和其他有关部门应当采取措施，推广植物病虫害综合防治和测土配方施肥技术以及高效低毒低残留农药，完善农药风险评估技术标准体系，加强农药监督管理，控制化肥和农药的过量使用，降低农业面源污染。
-/

/- 农业面源污染治理的部门职责。市及沿河县区农业农村部门和其他有关部门采取措施，落实推广、完善标准、监督管理和控制过量使用等职责，以降低农业面源污染 -/
inductive AgriculturalAgency where
  | cityRuralAffairs | riversideCountyOrDistrictRuralAffairs | otherRelevant | outsideScope

structure AgriculturalPollutionMeasures where
  integratedPlantPestManagementPromotion : Bool
  soilTestBasedFertilizationPromotion : Bool
  efficientLowToxicityLowResiduePesticidePromotion : Bool
  pesticideRiskAssessmentStandardsImprovement : Bool
  pesticideOversight : Bool
  excessiveFertilizerUseControl : Bool
  excessivePesticideUseControl : Bool

def hasRequiredAgriculturalMeasures (agency : AgriculturalAgency)
    (measures : AgriculturalPollutionMeasures) : Bool :=
  match agency with
  | .outsideScope => false
  | .cityRuralAffairs | .riversideCountyOrDistrictRuralAffairs | .otherRelevant =>
      measures.integratedPlantPestManagementPromotion &&
      measures.soilTestBasedFertilizationPromotion &&
      measures.efficientLowToxicityLowResiduePesticidePromotion &&
      measures.pesticideRiskAssessmentStandardsImprovement &&
      measures.pesticideOversight && measures.excessiveFertilizerUseControl &&
      measures.excessivePesticideUseControl

theorem coveredAgencyNeedsPesticideOversight (agency : AgriculturalAgency)
    (measures : AgriculturalPollutionMeasures)
    (covered : hasRequiredAgriculturalMeasures agency measures = true) :
    measures.pesticideOversight = true := by
  cases agency <;> simp [hasRequiredAgriculturalMeasures, Bool.and_eq_true] at covered
  all_goals exact covered.1.1.2

example : hasRequiredAgriculturalMeasures .otherRelevant
    ⟨true, true, true, true, true, true, true⟩ = true := by decide
example : hasRequiredAgriculturalMeasures .riversideCountyOrDistrictRuralAffairs
    ⟨true, true, true, true, false, true, true⟩ = false := by decide

end LocalLaw.«河南省».«焦作市».«焦作市大沙河保护条例»
