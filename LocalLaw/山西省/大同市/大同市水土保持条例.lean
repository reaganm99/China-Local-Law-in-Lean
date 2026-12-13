import Std

/- 《大同市水土保持条例》
大同市人民代表大会常务委员会 · 索引公布日 2019-12-06，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff808081713927d10171634a53d33499
-/

namespace LocalLaw.«山西省».«大同市».«大同市水土保持条例»

/- 原文
第三条　水土保持工作实行预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益的方针。
-/

/- 水土保持工作方针。以第三条列明的八项作为方针清单的核对标准 -/
structure ConservationGuidelines where
  preventionFirst : Bool
  protectionPriority : Bool
  comprehensivePlanning : Bool
  integratedTreatment : Bool
  locallyAdapted : Bool
  priorityFocus : Bool
  scientificManagement : Bool
  attentionToBenefits : Bool

def coversGuidelines (g : ConservationGuidelines) : Bool :=
  g.preventionFirst &&
    (g.protectionPriority && g.comprehensivePlanning && g.integratedTreatment &&
      g.locallyAdapted && g.priorityFocus && g.scientificManagement &&
      g.attentionToBenefits)

theorem planningCannotReplacePrevention (g : ConservationGuidelines)
    (h : g.preventionFirst = false) : coversGuidelines g = false := by
  simp [coversGuidelines, h]

example : coversGuidelines ⟨true, true, true, true, true, true, true, true⟩ = true := rfl
example : coversGuidelines ⟨false, true, true, true, true, true, true, true⟩ = false := rfl

/- 原文
第六条　市、县（区）人民政府鼓励和支持水土保持科学技术研究，安排专项资金，用于水土保持科学研究和试验，培养水土保持科技人才。
-/

/- 专项资金用途。市、县（区）人民政府安排专项资金用于水土保持科学研究和试验 -/
def listedFundingUse (concernsConservation forResearch forTrial : Bool) : Bool :=
  concernsConservation && (forResearch || forTrial)

theorem researchOrTrialsMustConcernConservation (conservation research trial : Bool) :
    listedFundingUse conservation research trial = true ↔
      conservation = true ∧ (research = true ∨ trial = true) := by
  cases conservation <;> cases research <;> cases trial <;> decide

example : listedFundingUse true false true = true := rfl
example : listedFundingUse false true true = false := rfl

end LocalLaw.«山西省».«大同市».«大同市水土保持条例»
