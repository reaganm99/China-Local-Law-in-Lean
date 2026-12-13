import Std

/- 《沈阳市科学技术进步条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2025-06-23，施行日 2025-08-01
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f81c10759d9
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市科学技术进步条例»

/- 原文
第十四条　市和区、县（市）人民政府及其有关部门应当强化科技创新对乡村振兴的支撑作用，支持生物育种、黑土地保护、农产品精深加工技术创新，支持开展现代种养、农作物病虫害防治、农业面源污染防治、高端智能农机装备自主研发等技术攻关和推广应用，支持开展农业科技社会化服务体系建设。
-/

/- 乡村振兴科技支持的部分行政任务。市和区县（市）人民政府及其有关部门应支持黑土地保护和农产品精深加工技术创新、农业面源污染防治及智能农机自主研发等技术攻关和推广应用，并支持建设农业科技社会化服务体系。 -/
inductive RuralScienceSupportBody where
  | municipalGovernment
  | districtOrCountyGovernment
  | municipalRelevantDepartment
  | districtOrCountyRelevantDepartment
  | other
  deriving DecidableEq

inductive RuralScienceSupportActivity where
  | blackSoilInnovation
  | farmProductProcessingInnovation
  | diffusePollutionTechnology
  | smartFarmEquipmentTechnology
  | agriculturalScienceServices
  | other
  deriving DecidableEq

def ruralScienceSupportRequired (body : RuralScienceSupportBody)
    (activity : RuralScienceSupportActivity) : Bool :=
  decide (body ≠ .other ∧ activity ≠ .other)

theorem municipalDepartmentSupportsAgriculturalServices :
    ruralScienceSupportRequired .municipalRelevantDepartment .agriculturalScienceServices =
      true := by decide

example : ruralScienceSupportRequired .districtOrCountyGovernment .blackSoilInnovation = true := by decide
example : ruralScienceSupportRequired .other .smartFarmEquipmentTechnology = false := by decide

end LocalLaw.«辽宁省».«沈阳市».«沈阳市科学技术进步条例»
