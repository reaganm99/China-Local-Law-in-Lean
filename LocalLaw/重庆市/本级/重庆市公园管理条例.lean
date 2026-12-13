import Std

/- 《重庆市公园管理条例》
重庆市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
-/

namespace LocalLaw.«重庆市».«本级».«重庆市公园管理条例»

/- 原文
第二十六条　单位和个人在公园内举办大型游乐、展览等活动，应征得公园管理机构和城市园林绿化主管部门及公安等部门的同意，并依法办理有关手续。
-/

/- 公园内举办大型游乐、展览等活动。须经公园管理机构、城市园林绿化主管部门和公安等部门同意，并依法办理有关手续 -/
def meetsParkEventRequirements (parkApproval greeningApproval otherRequiredApprovals
    formalitiesCompleted : Bool) : Bool :=
  parkApproval && greeningApproval && otherRequiredApprovals && formalitiesCompleted

theorem approvalsDoNotReplaceParkEventFormalities (formalitiesCompleted : Bool) :
    meetsParkEventRequirements true true true formalitiesCompleted = formalitiesCompleted := by
  simp [meetsParkEventRequirements]

example : meetsParkEventRequirements true true true true = true := by decide
example : meetsParkEventRequirements true false true true = false := by decide

/- 原文
第二十八条　除老、幼、病、残者专用的代步车辆外，其他车辆未经公园管理机构许可不得进入公园。
-/

/- 车辆进入公园。老、幼、病、残者专用的代步车辆豁免本条许可要求，其余车辆未经公园管理机构许可不得进入 -/
def barredFromPark (dedicatedMobilityVehicle hasParkPermission : Bool) : Bool :=
  !dedicatedMobilityVehicle && !hasParkPermission

theorem dedicatedMobilityVehicleIsExempt (hasParkPermission : Bool) :
    barredFromPark true hasParkPermission = false := by
  simp [barredFromPark]

example : barredFromPark false false = true := by decide
example : barredFromPark false true = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市公园管理条例»


/- 《重庆市公园管理条例》
重庆市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
-/

namespace LocalLaw.«重庆市».«本级».«重庆市公园管理条例».Extra6

/- 原文
第六条　发展改革、住房城乡建设、规划自然资源、生态环境、公安等职能部门，按照各自职责，协同城市园林绿化主管部门做好公园的规划、建设和管理工作。
-/

/- 公园部门协作。各部门依法依职与绿化主管部门协同规划建设管理。 -/
def parkAdministrationCoordination (competentDepartmentsActWithinRemits coordinatesWithGreeningAuthority plansParks buildsParks managesParks : Bool) : Bool :=
  competentDepartmentsActWithinRemits && coordinatesWithGreeningAuthority && plansParks && buildsParks && managesParks

theorem parkAdministrationCoordinationIff (competentDepartmentsActWithinRemits coordinatesWithGreeningAuthority plansParks buildsParks managesParks : Bool) :
    parkAdministrationCoordination competentDepartmentsActWithinRemits coordinatesWithGreeningAuthority plansParks buildsParks managesParks = true ↔ competentDepartmentsActWithinRemits = true ∧ coordinatesWithGreeningAuthority = true ∧ plansParks = true ∧ buildsParks = true ∧ managesParks = true := by
  simp [parkAdministrationCoordination, Bool.and_eq_true, and_assoc]

example : parkAdministrationCoordination true true true true true = true := by decide
example : parkAdministrationCoordination false true true true true = false := by decide
example : parkAdministrationCoordination true false true true true = false := by decide
example : parkAdministrationCoordination true true false true true = false := by decide
example : parkAdministrationCoordination true true true false true = false := by decide
example : parkAdministrationCoordination true true true true false = false := by decide

/- 原文
第二十四条　公园管理机构对植物、动物养护管理应当做到：
（一）遵守园林植物栽植和养护的技术规程，提高园林艺术水平；
（二）加强对观赏动物的饲养、保护、繁育和研究，扩大珍稀、濒危动物种群，依法做好动物的引进、交换、调配工作；
（三）依法对古树名木、文物古迹、寺观教堂和优秀近代建筑实行保护。
-/

/- 公园管理责任。公园机构承担植物养护、观赏动物保护管理、法定古树与文化建筑保护，模型不展开繁育技术。 -/
def parkConservationManagement (followsPlantMaintenanceRules improvesLandscapeQuality managesAndProtectsOrnamentalAnimals lawfulAnimalExchangeAndAllocation protectsListedTreesAndCulturalSites : Bool) : Bool :=
  followsPlantMaintenanceRules && improvesLandscapeQuality && managesAndProtectsOrnamentalAnimals && lawfulAnimalExchangeAndAllocation && protectsListedTreesAndCulturalSites

theorem parkConservationManagementIff (followsPlantMaintenanceRules improvesLandscapeQuality managesAndProtectsOrnamentalAnimals lawfulAnimalExchangeAndAllocation protectsListedTreesAndCulturalSites : Bool) :
    parkConservationManagement followsPlantMaintenanceRules improvesLandscapeQuality managesAndProtectsOrnamentalAnimals lawfulAnimalExchangeAndAllocation protectsListedTreesAndCulturalSites = true ↔ followsPlantMaintenanceRules = true ∧ improvesLandscapeQuality = true ∧ managesAndProtectsOrnamentalAnimals = true ∧ lawfulAnimalExchangeAndAllocation = true ∧ protectsListedTreesAndCulturalSites = true := by
  simp [parkConservationManagement, Bool.and_eq_true, and_assoc]

example : parkConservationManagement true true true true true = true := by decide
example : parkConservationManagement false true true true true = false := by decide
example : parkConservationManagement true false true true true = false := by decide
example : parkConservationManagement true true false true true = false := by decide
example : parkConservationManagement true true true false true = false := by decide
example : parkConservationManagement true true true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市公园管理条例».Extra6
