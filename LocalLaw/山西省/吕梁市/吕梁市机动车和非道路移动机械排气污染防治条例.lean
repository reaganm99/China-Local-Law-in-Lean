import Std

/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2018-10-11，施行日 2018-11-01
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市机动车和非道路移动机械排气污染防治条例»

/- 原文
第十四条　在本市销售的车用燃料应当不低于本市执行的阶段性标准，销售单位应当在经营场所显著位置标示销售产品的有关标准。
-/

/- 在本市销售的车用燃料。销售的燃料应达到本市执行的阶段性标准，显著位置还应标示有关标准。 -/
def fuelSaleMeetsRequirements (grade localMinimum : Nat) (prominentNotice : Bool) : Bool :=
  decide (localMinimum ≤ grade) && prominentNotice

theorem fuelGradeWithoutNoticeFails (grade localMinimum : Nat) :
    fuelSaleMeetsRequirements grade localMinimum false = false := by
  simp [fuelSaleMeetsRequirements]

example : fuelSaleMeetsRequirements 5 5 true = true := by decide
example : fuelSaleMeetsRequirements 4 5 true = false := by decide

/- 原文
第三十条　违反本条例规定，施工单位使用排放不合格的非道路移动机械进入施工现场作业的，或者非道路移动机械未按照规定加装、更换污染控制装置的，由县级以上人民政府环境保护等主管部门按照职责责令施工单位改正，处五千元的罚款。
-/

/- 施工现场使用非道路移动机械或未依规配置污染控制装置。使用排放不合格机械进入现场作业，或未依规加装、更换污染控制装置，均触发五千元罚款。 -/
def siteEquipmentFine
    (usedOnSite emissionsNoncompliant requiredDeviceWorkOmitted : Bool) : Option Nat :=
  if (usedOnSite && emissionsNoncompliant) || requiredDeviceWorkOmitted then
    some 5000
  else
    none

theorem noncompliantOnsiteUseTriggersFine (deviceWorkOmitted : Bool) :
    siteEquipmentFine true true deviceWorkOmitted = some 5000 := by
  rfl

example : siteEquipmentFine false false true = some 5000 := by decide
example : siteEquipmentFine false true false = none := by decide

end LocalLaw.«山西省».«吕梁市».«吕梁市机动车和非道路移动机械排气污染防治条例»


/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2018-10-11，施行日 2018-11-01
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市机动车和非道路移动机械排气污染防治条例».Extra24

/- 原文
第二十四条　城市人民政府根据大气环境质量状况，划定并公布禁止使用高排放非道路移动机械的区域。环境保护主管部门对禁止区域进行实时监控。
-/

/- 高排放机械禁用区划定及公布。城市政府依据大气环境质量划定且公布区划，环保主管部门负责监督 -/
def mobileMachineryExclusionZoneDuty (cityGovernment basedOnAirQuality exclusionAreaDesignated publiclyAnnounced : Bool) : Bool :=
  cityGovernment && basedOnAirQuality && exclusionAreaDesignated && publiclyAnnounced

theorem mobileMachineryExclusionZoneDutyBoundary :
    mobileMachineryExclusionZoneDuty true true true true = true ∧ mobileMachineryExclusionZoneDuty true true true false = false := by decide

example : mobileMachineryExclusionZoneDuty true true true true = true := by decide
example : mobileMachineryExclusionZoneDuty true true true false = false := by decide

end LocalLaw.«山西省».«吕梁市».«吕梁市机动车和非道路移动机械排气污染防治条例».Extra24
