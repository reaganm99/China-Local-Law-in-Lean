import Std

/- 《随州市府澴河流域保护条例》
随州市人民代表大会常务委员会 · 索引公布日 2024-12-18，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
-/

namespace LocalLaw.«湖北省».«随州市».«随州市府澴河流域保护条例»

/- 原文
第二十七条　市、县（市、区）人民政府农业农村主管部门应当指导农业生产经营者科学使用化肥、农药、农用薄膜，推进测土配方施肥和农作物病虫害绿色防控，推广使用有机肥和高效、低毒、低残留农药，指导开展农业废弃物回收和集中处理，防治农业面源污染。
-/

/- 农业废弃物回收和集中处理的指导职责。市、县（市、区）人民政府农业农村主管部门应当指导开展农业废弃物回收和集中处理。以部门属性和指导事项分别界定该项职责的主体与范围。 -/
inductive AgriculturalWasteActivity where
  | recovery
  | centralizedTreatment
  | other
  deriving DecidableEq

def agriculturalWasteGuidanceDuty (municipalOrCountyGovernment agricultureDepartment : Bool)
    (activity : AgriculturalWasteActivity) : Bool :=
  municipalOrCountyGovernment && agricultureDepartment &&
    (decide (activity = .recovery) || decide (activity = .centralizedTreatment))

theorem agriculturalWasteGuidanceDuty_iff (municipalOrCountyGovernment agricultureDepartment : Bool)
    (activity : AgriculturalWasteActivity) :
    agriculturalWasteGuidanceDuty municipalOrCountyGovernment agricultureDepartment activity = true ↔
      municipalOrCountyGovernment = true ∧ agricultureDepartment = true ∧
        (activity = .recovery ∨ activity = .centralizedTreatment) := by
  simp [agriculturalWasteGuidanceDuty, and_assoc]

example : agriculturalWasteGuidanceDuty true true .recovery = true := by decide
example : agriculturalWasteGuidanceDuty true true .centralizedTreatment = true := by decide
example : agriculturalWasteGuidanceDuty true false .recovery = false := by decide
example : agriculturalWasteGuidanceDuty true true .other = false := by decide

end LocalLaw.«湖北省».«随州市».«随州市府澴河流域保护条例»
