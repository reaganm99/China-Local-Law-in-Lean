import Std

/- 《洛阳市洛阳牡丹保护与发展条例》
洛阳市人民代表大会常务委员会 · 索引公布日 2023-10-19，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市洛阳牡丹保护与发展条例»

/- 原文
第十二条　市林业、科学技术部门以及市农林科学院、重点实验室等科研机构应当加大花期延长、反季节牡丹栽培、新品种培育等关键技术研发攻关，推动牡丹基因等方面科研成果的转化、应用，实现牡丹种植产业发展现代化。
-/

/- 列明主管部门和科研机构职责。市林业科技部门及列明科研机构推动牡丹科学研究及成果转化 -/
def peonyResearchAdministrativeDuty (listedDepartmentOrInstitution peonyResearch promotesTransfer : Bool) : Bool :=
  listedDepartmentOrInstitution && peonyResearch && promotesTransfer

theorem peonyResearchAdministrativeDutyBoundary :
    peonyResearchAdministrativeDuty true true true = true ∧ peonyResearchAdministrativeDuty true true false = false := by decide

example : peonyResearchAdministrativeDuty true true true = true := by decide
example : peonyResearchAdministrativeDuty true true false = false := by decide

/- 原文
第三十五条　在旅游景区、牡丹观赏园、街巷绿地科学规划布局牡丹主题剧本娱乐、汉服体验、街头表演等年轻化消费业态，打造沉浸式体验场景。
-/

/- 主题消费业态的场所规划。在列明景区观赏园及街巷绿地规划牡丹主题体验业态 -/
def peonyTourismPlanning (scenicSite peonyGarden neighborhoodGreenSpace peonyTheme experienceBusiness : Bool) : Bool :=
  (scenicSite || peonyGarden || neighborhoodGreenSpace) && peonyTheme && experienceBusiness

theorem peonyTourismPlanningBoundary :
    peonyTourismPlanning true true true true true = true ∧ peonyTourismPlanning true true true true false = false := by decide

example : peonyTourismPlanning true true true true true = true := by decide
example : peonyTourismPlanning true true true true false = false := by decide

/- 原文
第四十一条　支持高等院校和科研院所设立实验室、工程技术中心、研发中心等牡丹科研机构，推进牡丹科技创新和成果转化。
-/

/- 支持院校和院所建设科研机构。支持高等院校及科研院所设立列明牡丹科研机构 -/
def peonyResearchInstitutionSupport (university researchInstitute laboratory technologyCenter researchCenter peonyResearch : Bool) : Bool :=
  (university || researchInstitute) && (laboratory || technologyCenter || researchCenter) && peonyResearch

theorem peonyResearchInstitutionSupportBoundary :
    peonyResearchInstitutionSupport true true true true true true = true ∧ peonyResearchInstitutionSupport true true true true true false = false := by decide

example : peonyResearchInstitutionSupport true true true true true true = true := by decide
example : peonyResearchInstitutionSupport true true true true true false = false := by decide

end LocalLaw.«河南省».«洛阳市».«洛阳市洛阳牡丹保护与发展条例»
