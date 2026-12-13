import Std

/- 《鹰潭市智慧城市促进条例》
鹰潭市人民代表大会常务委员会 · 索引公布日 2020-04-14，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
-/

namespace LocalLaw.«江西省».«鹰潭市».«鹰潭市智慧城市促进条例»

/- 原文
第八条　本条例所称智慧城市发展规划，包括全市智慧城市发展总体规划和部门、领域、区域智慧城市发展专项规划。
-/

/- 智慧城市发展规划的定义。纳入全市总体规划和部门、领域、区域专项规划。 -/
inductive PlanKind where
  | citywideGeneral
  | departmentSpecialized
  | sectorSpecialized
  | regionalSpecialized
  | other

def isSmartCityDevelopmentPlan : PlanKind → Bool
  | .citywideGeneral | .departmentSpecialized | .sectorSpecialized | .regionalSpecialized => true
  | .other => false

theorem article8_specialized_plans_included :
    isSmartCityDevelopmentPlan .departmentSpecialized = true ∧
    isSmartCityDevelopmentPlan .sectorSpecialized = true ∧
    isSmartCityDevelopmentPlan .regionalSpecialized = true := by decide

example : isSmartCityDevelopmentPlan .citywideGeneral = true := by decide
example : isSmartCityDevelopmentPlan .other = false := by decide

/- 原文
第四十五条　网信部门、公安机关等应当依照法律、法规的规定，加强网络安全监督管理，完善网络安全应急管理体系，提高网络安全监测、预警、防御和突发事件处置能力。
-/

/- 网络安全行政管理职责。仅核对网信部门、公安机关等法定主体，是否在依法加强监督管理的同时完善应急管理体系。其他能力建设另核。 -/
def cityGovernanceReview (competentBody lawfulSupervision governanceImproved : Bool) : Bool :=
  competentBody && lawfulSupervision && governanceImproved

theorem cityGovernanceBoth (b s : Bool) : cityGovernanceReview b s false = false := by
  cases b <;> cases s <;> decide

example : cityGovernanceReview true true true = true := rfl
example : cityGovernanceReview false true true = false := rfl
example : cityGovernanceReview true false true = false := rfl

end LocalLaw.«江西省».«鹰潭市».«鹰潭市智慧城市促进条例»
