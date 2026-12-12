import Std

/- 《台州市城市更新条例》
台州市人民代表大会常务委员会 · 索引公布日 2024-10-10，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
-/

namespace LocalLaw.«浙江省».«台州市».«台州市城市更新条例»

/- 原文
第十七条　城市更新实施主体应当在完成区域现状基础调查、更新意愿征询、存量资源整合等工作后，根据国土空间详细规划、片区策划方案等，编制城市更新项目实施方案。
项目实施方案主要包括更新方式、设计方案、资金统筹和运营方案、历史文化保护传承等内容。
城市更新中涉及土地供应的具体建设项目，无需编制项目实施方案。
-/

/- 项目实施方案的编制与例外。以涉及土地供应的具体建设项目为免编例外。对其余项目核对列举的准备工作和编制依据。 -/
def readyForImplementationPlan (landSupplyConstructionProject surveyComplete
    consultationComplete resourceIntegrationComplete followsPlanningBasis : Bool) : Bool :=
  !landSupplyConstructionProject && surveyComplete && consultationComplete &&
    resourceIntegrationComplete && followsPlanningBasis

theorem landSupplyProjectExemptsPlan
    (surveyComplete consultationComplete resourceIntegrationComplete
      followsPlanningBasis : Bool) :
    readyForImplementationPlan true surveyComplete consultationComplete
      resourceIntegrationComplete followsPlanningBasis = false := by
  simp [readyForImplementationPlan]

example : readyForImplementationPlan false true true true true = true := by decide
example : readyForImplementationPlan false true false true true = false := by decide

/- 原文
第三十条　符合国家相关政策的城市更新项目，按照规定享受行政事业性收费、政府性基金收费减免，依法享受税收优惠政策。
对利用小区内空地、绿地及拆除违法建设腾空土地等加装电梯和建设各类环境及配套设施、公共服务设施，可以不增收土地价款。
-/

/- 第二款土地价款。利用小区列举土地等加装电梯或建设列举设施时，可不增收土地价款。 -/
def mayWaiveAdditionalLandPrice (usesEligibleCommunityLand installsElevator
    buildsEnvironmentOrSupportingFacilities buildsPublicServiceFacilities : Bool) : Bool :=
  usesEligibleCommunityLand &&
    (installsElevator || buildsEnvironmentOrSupportingFacilities ||
      buildsPublicServiceFacilities)

theorem elevatorOnEligibleLandMayWaiveAdditionalPrice
    (buildsEnvironmentOrSupportingFacilities buildsPublicServiceFacilities : Bool) :
    mayWaiveAdditionalLandPrice true true buildsEnvironmentOrSupportingFacilities
      buildsPublicServiceFacilities = true := by
  simp [mayWaiveAdditionalLandPrice]

example : mayWaiveAdditionalLandPrice true false false true = true := by decide
example : mayWaiveAdditionalLandPrice false true true true = false := by decide

end LocalLaw.«浙江省».«台州市».«台州市城市更新条例»
