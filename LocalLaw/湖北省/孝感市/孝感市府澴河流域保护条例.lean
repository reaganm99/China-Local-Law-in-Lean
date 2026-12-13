import Std

/- 《孝感市府澴河流域保护条例》
孝感市人民代表大会常务委员会 · 索引公布日 2024-12-19，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
-/

namespace LocalLaw.«湖北省».«孝感市».«孝感市府澴河流域保护条例»

/- 原文
第二十五条　市、县（市、区）人民政府农业农村主管部门应当指导农业生产经营者科学合理使用农药、化肥等农业投入品，推进测土配方施肥和农作物病虫害绿色防控，推广使用有机肥和高效低毒低残留农药，开展农业废弃物回收利用和集中处理，控制农业面源污染。
-/

/- 农业废弃物管理职责。市、县（市、区）人民政府农业农村主管部门应开展农业废弃物回收利用和集中处理，控制农业面源污染。 -/
inductive Department
  | municipalAgriculture
  | countyLevelAgriculture
  | other

def wasteManagementDutiesMet
    (department : Department) (recoveryAndReuse centralizedTreatment : Bool) : Bool :=
  match department with
  | .municipalAgriculture | .countyLevelAgriculture =>
      recoveryAndReuse && centralizedTreatment
  | .other => true

theorem recoveryAloneLeavesWasteDutiesIncomplete :
    wasteManagementDutiesMet .municipalAgriculture true false = false ∧
      wasteManagementDutiesMet .countyLevelAgriculture true false = false := by
  decide

example : wasteManagementDutiesMet .countyLevelAgriculture true true = true := by decide
example : wasteManagementDutiesMet .municipalAgriculture false true = false := by decide

end LocalLaw.«湖北省».«孝感市».«孝感市府澴河流域保护条例»
