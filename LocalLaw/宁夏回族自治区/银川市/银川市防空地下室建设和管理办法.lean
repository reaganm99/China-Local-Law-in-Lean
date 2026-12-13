import Std

/- 《银川市防空地下室建设和管理办法》
银川市人民代表大会常务委员会 · 索引公布日 2024-01-30，施行日 2024-01-30
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02dc0153a36
-/

namespace LocalLaw.«宁夏回族自治区».«银川市».«银川市防空地下室建设和管理办法»

/- 原文
第一条　为了加强银川市防空地下室建设和管理，提高城市防空抗毁能力，保护国家和人民生命财产安全，根据《中华人民共和国人民防空法》和《宁夏回族自治区实施〈中华人民共和国人民防空法〉办法》等法律、法规的规定，结合本市实际，制定本办法。
-/

/- 立法目的中建设和管理两项工作。加强建设、加强管理均应满足。 -/
def basementGovernanceObjectives (strengthenConstruction strengthenManagement : Bool) : Bool :=
  strengthenConstruction && strengthenManagement

theorem basementGovernanceObjectives_iff (strengthenConstruction strengthenManagement : Bool) :
    basementGovernanceObjectives strengthenConstruction strengthenManagement = true ↔ strengthenConstruction = true ∧ strengthenManagement = true := by
  simp [basementGovernanceObjectives, Bool.and_eq_true]

example : basementGovernanceObjectives true true = true := by decide
example : basementGovernanceObjectives false true = false := by decide

/- 原文
第三条　本市行政区域内防空地下室的建设和管理适用本办法。
-/

/- 办法地域及事项范围。本市行政区域内、防空地下室的建设或者管理均应满足。 -/
def basementAdministrativeScope (withinMunicipality constructionOrManagement : Bool) : Bool :=
  withinMunicipality && constructionOrManagement

theorem basementAdministrativeScope_iff (withinMunicipality constructionOrManagement : Bool) :
    basementAdministrativeScope withinMunicipality constructionOrManagement = true ↔ withinMunicipality = true ∧ constructionOrManagement = true := by
  simp [basementAdministrativeScope, Bool.and_eq_true]

example : basementAdministrativeScope true true = true := by decide
example : basementAdministrativeScope false true = false := by decide

/- 原文
第四条　银川市人民防空主管部门（以下简称市人防主管部门）按照有关法律、法规，负责本市行政区域内防空地下室建设和管理工作。
-/

/- 市主管部门的建设管理职责。属于本市区域的防空地下室建设管理事项时，须由市人民防空主管部门负责。 -/
def municipalAdministration (withinMunicipalScope municipalDepartmentResponsible : Bool) : Bool :=
  !withinMunicipalScope || municipalDepartmentResponsible

theorem municipalAdministration_required (municipalDepartmentResponsible : Bool) :
    municipalAdministration true municipalDepartmentResponsible = true ↔ municipalDepartmentResponsible = true := by
  simp [municipalAdministration]

example : municipalAdministration true true = true := by decide
example : municipalAdministration true false = false := by decide

/- 原文
第五条　防空地下室建设和管理应当坚持长期准备、重点建设、平战结合的方针，贯彻与经济建设协调发展，与城市建设相结合的原则。
-/

/- 与经济建设和城市建设的协调原则。与经济建设协调发展、与城市建设相结合均应满足。 -/
def developmentCoordination (coordinatedWithEconomy integratedWithUrbanDevelopment : Bool) : Bool :=
  coordinatedWithEconomy && integratedWithUrbanDevelopment

theorem developmentCoordination_iff (coordinatedWithEconomy integratedWithUrbanDevelopment : Bool) :
    developmentCoordination coordinatedWithEconomy integratedWithUrbanDevelopment = true ↔ coordinatedWithEconomy = true ∧ integratedWithUrbanDevelopment = true := by
  simp [developmentCoordination, Bool.and_eq_true]

example : developmentCoordination true true = true := by decide
example : developmentCoordination false true = false := by decide

/- 原文
第七条　新建民用建筑，建设单位应当按照国家规定的标准修建防空地下室。
-/

/- 新建民用建筑的建设义务。新建民用建筑时，须由建设单位按照国家标准修建防空地下室。 -/
def newCivilBuildingDuty (newCivilBuilding compliantBasementBuilt : Bool) : Bool :=
  !newCivilBuilding || compliantBasementBuilt

theorem newCivilBuildingDuty_required (compliantBasementBuilt : Bool) :
    newCivilBuildingDuty true compliantBasementBuilt = true ↔ compliantBasementBuilt = true := by
  simp [newCivilBuildingDuty]

example : newCivilBuildingDuty true true = true := by decide
example : newCivilBuildingDuty true false = false := by decide

/- 原文
第八条　凡符合本办法第七条规定的防空地下室建设项目，自然资源主管部门应当纳入项目总体规划，建设单位应当将人防建设经费列入建设项目总投资。
-/

/- 符合第七条项目的规划和经费手续。由自然资源主管部门纳入总体规划、由建设单位将人防建设经费列入项目总投资均应满足。 -/
def projectPlanAndBudget (includedInOverallPlan costIncludedInInvestment : Bool) : Bool :=
  includedInOverallPlan && costIncludedInInvestment

theorem projectPlanAndBudget_iff (includedInOverallPlan costIncludedInInvestment : Bool) :
    projectPlanAndBudget includedInOverallPlan costIncludedInInvestment = true ↔ includedInOverallPlan = true ∧ costIncludedInInvestment = true := by
  simp [projectPlanAndBudget, Bool.and_eq_true]

example : projectPlanAndBudget true true = true := by decide
example : projectPlanAndBudget false true = false := by decide

/- 原文
第九条　承担防空地下室设计任务的单位应当具有人防工程设计资质。
-/

/- 承担设计任务单位的资质。单位承担设计任务时，须具备人防工程设计资质。 -/
def designQualification (undertakesDesign holdsRequiredQualification : Bool) : Bool :=
  !undertakesDesign || holdsRequiredQualification

theorem designQualification_required (holdsRequiredQualification : Bool) :
    designQualification true holdsRequiredQualification = true ↔ holdsRequiredQualification = true := by
  simp [designQualification]

example : designQualification true true = true := by decide
example : designQualification true false = false := by decide

/- 原文
第十二条　建设单位需要变更防空地下室设计的，一般性技术变更，应当经原设计单位同意；任何单位和个人不得批准减少应当建设防空地下室面积或者降低防空地下室的防护标准。
-/

/- 一般性设计变更的同意手续。建设单位拟作一般性技术变更时，须取得原设计单位同意。 -/
def ordinaryDesignChange (ordinaryTechnicalChange originalDesignerAgreed : Bool) : Bool :=
  !ordinaryTechnicalChange || originalDesignerAgreed

theorem ordinaryDesignChange_required (originalDesignerAgreed : Bool) :
    ordinaryDesignChange true originalDesignerAgreed = true ↔ originalDesignerAgreed = true := by
  simp [ordinaryDesignChange]

example : ordinaryDesignChange true true = true := by decide
example : ordinaryDesignChange true false = false := by decide

/- 原文
第十四条　防空地下室工程竣工后，由市人防主管部门会同有关部门按照基本建设程序进行验收；未经市人防主管部门验收或者验收不合格的，防空地下室不得交付使用。
-/

/- 交付使用的验收门槛。交付使用时，须通过市人防主管部门验收。 -/
def deliveryAcceptance (deliveredForUse municipalAcceptancePassed : Bool) : Bool :=
  !deliveredForUse || municipalAcceptancePassed

theorem deliveryAcceptance_required (municipalAcceptancePassed : Bool) :
    deliveryAcceptance true municipalAcceptancePassed = true ↔ municipalAcceptancePassed = true := by
  simp [deliveryAcceptance]

example : deliveryAcceptance true true = true := by decide
example : deliveryAcceptance true false = false := by decide

/- 原文
第十六条　新建民用建筑因地质、施工等客观条件不适于修建防空地下室的，按照《宁夏回族自治区实施〈中华人民共和国人民防空法〉办法》第十二条的规定报批和缴纳防空地下室易地建设费。
防空地下室易地建设费应当全额纳入人防经费预算管理，统筹安排并专项用于易地建设人防工程。
-/

/- 易地建设费的预算和用途。全额纳入人防经费预算管理、统筹安排、专项用于易地建设人防工程均应满足。 -/
def relocationFeeBudget (fullyBudgeted centrallyArranged earmarkedForRelocation : Bool) : Bool :=
  fullyBudgeted && centrallyArranged && earmarkedForRelocation

theorem relocationFeeBudget_iff (fullyBudgeted centrallyArranged earmarkedForRelocation : Bool) :
    relocationFeeBudget fullyBudgeted centrallyArranged earmarkedForRelocation = true ↔ fullyBudgeted = true ∧ centrallyArranged = true ∧ earmarkedForRelocation = true := by
  simp [relocationFeeBudget, Bool.and_eq_true, and_assoc]

example : relocationFeeBudget true true true = true := by decide
example : relocationFeeBudget false true true = false := by decide

/- 原文
第十七条　依法应当缴纳防空地下室易地建设费的，由市人防主管部门对建筑面积和缴费金额进行审核。
建设单位应当在办理建设工程规划许可证之前全额缴纳防空地下室易地建设费。
-/

/- 依法缴费时的审核和缴费顺序。市人防主管部门审核建筑面积、市人防主管部门审核缴费金额、建设单位在办理规划许可前全额缴费均应满足。 -/
def relocationFeeProcedure (areaReviewed amountReviewed paidInFullBeforePlanningPermit : Bool) : Bool :=
  areaReviewed && amountReviewed && paidInFullBeforePlanningPermit

theorem relocationFeeProcedure_iff (areaReviewed amountReviewed paidInFullBeforePlanningPermit : Bool) :
    relocationFeeProcedure areaReviewed amountReviewed paidInFullBeforePlanningPermit = true ↔ areaReviewed = true ∧ amountReviewed = true ∧ paidInFullBeforePlanningPermit = true := by
  simp [relocationFeeProcedure, Bool.and_eq_true, and_assoc]

example : relocationFeeProcedure true true true = true := by decide
example : relocationFeeProcedure false true true = false := by decide

/- 原文
第二十条　严禁下列侵害防空地下室的行为：
（一）在防空地下室内生产和储存易燃、易爆、剧毒、腐蚀性和放射性等危险物品；
（二）向防空地下室排入废水、废气或者倾倒废弃物；
（三）堵塞防空地下室的连接通道、进出口或者通风口；
（四）改变防空地下室的主体结构；
（五）在防空地下室安全范围内进行爆破、采石等危害防空地下室安全的行为；
（六）其它危害防空地下室安全和降低防空效能的行为。
-/

/- 第二项排放及倾倒禁令。行为涉及该办法管理的防空地下室时，须避免向其排入废水、废气或倾倒废弃物。 -/
def noWasteDischarge (subjectToBasementRules noWasteDischarged : Bool) : Bool :=
  !subjectToBasementRules || noWasteDischarged

theorem noWasteDischarge_required (noWasteDischarged : Bool) :
    noWasteDischarge true noWasteDischarged = true ↔ noWasteDischarged = true := by
  simp [noWasteDischarge]

example : noWasteDischarge true true = true := by decide
example : noWasteDischarge true false = false := by decide

/- 原文
第二十一条　因城市建设或者特殊需要有下列行为的，经市人防主管部门批准，并采取相应的防范措施后方可进行：
（一）在防空地下室安全范围内埋设管线和修建建筑物；
（二）改造防空地下室内部非主体结构。
-/

/- 实施所列行为时的程序门槛。获得市人防主管部门批准、采取相应防范措施均应满足。 -/
def specialWorkApproval (municipalApproval preventiveMeasuresTaken : Bool) : Bool :=
  municipalApproval && preventiveMeasuresTaken

theorem specialWorkApproval_iff (municipalApproval preventiveMeasuresTaken : Bool) :
    specialWorkApproval municipalApproval preventiveMeasuresTaken = true ↔ municipalApproval = true ∧ preventiveMeasuresTaken = true := by
  simp [specialWorkApproval, Bool.and_eq_true]

example : specialWorkApproval true true = true := by decide
example : specialWorkApproval false true = false := by decide

/- 原文
第二十二条　任何单位和个人不得破坏或者擅自拆除防空地下室及其附属设施，确需拆除的，应当经市人防主管部门批准，并由拆除者补建、维修或者补偿。
-/

/- 确需拆除时的批准和后续责任。取得市人防主管部门批准、由拆除者补建、维修或者补偿均应满足。 -/
def necessaryDemolition (municipalApproval rebuiltRepairedOrCompensated : Bool) : Bool :=
  municipalApproval && rebuiltRepairedOrCompensated

theorem necessaryDemolition_iff (municipalApproval rebuiltRepairedOrCompensated : Bool) :
    necessaryDemolition municipalApproval rebuiltRepairedOrCompensated = true ↔ municipalApproval = true ∧ rebuiltRepairedOrCompensated = true := by
  simp [necessaryDemolition, Bool.and_eq_true]

example : necessaryDemolition true true = true := by decide
example : necessaryDemolition false true = false := by decide

/- 原文
第二十四条　违反本办法规定的，依照《中华人民共和国人民防空法》和《宁夏回族自治区实施〈中华人民共和国人民防空法〉办法》的规定予以处罚。
-/

/- 处罚所据规范。违反本办法规定时，须依条文援引的法律及自治区实施办法予以处罚。 -/
def penaltyReference (violationOfMeasures penaltyBasedOnCitedLaws : Bool) : Bool :=
  !violationOfMeasures || penaltyBasedOnCitedLaws

theorem penaltyReference_required (penaltyBasedOnCitedLaws : Bool) :
    penaltyReference true penaltyBasedOnCitedLaws = true ↔ penaltyBasedOnCitedLaws = true := by
  simp [penaltyReference]

example : penaltyReference true true = true := by decide
example : penaltyReference true false = false := by decide

end LocalLaw.«宁夏回族自治区».«银川市».«银川市防空地下室建设和管理办法»


/- 《银川市防空地下室建设和管理办法》
银川市人民代表大会常务委员会 · 索引公布日 2024-01-30，施行日 2024-01-30
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02dc0153a36
-/

namespace LocalLaw.«宁夏回族自治区».«银川市».«银川市防空地下室建设和管理办法».Extra2

/- 原文
第二条　本办法所称防空地下室是指结合住宅、旅馆、招待所、商店、院校和办公、科研、医疗等民用建筑修建的战时可用于防空的地下室。
-/

/- 结合民用建筑修建的地下室范围。结合条列民用建筑修建并在法定用途条件下可用于防空的地下室属本办法范围 -/
def civilDefenseBasementScope (basement attachedToListedCivilBuilding designatedCivilDefenseUse : Bool) : Bool :=
  basement && attachedToListedCivilBuilding && designatedCivilDefenseUse

theorem civilDefenseBasementScopeBoundary :
    civilDefenseBasementScope true true true = true ∧ civilDefenseBasementScope true true false = false := by decide

example : civilDefenseBasementScope true true true = true := by decide
example : civilDefenseBasementScope true true false = false := by decide

/- 原文
第十九条　防空地下室的维护管理应当达到下列标准：
（一）工程结构完好；
（二）工程内部环境整洁，无渗漏水，空气、饮水符合卫生要求；
（三）防护密闭设备、设施性能良好，风、水、电系统工作正常；
（四）金属、木质部件无锈蚀、损坏；
（五）进出口道路畅通，消防设施、孔口伪装设备完好。
-/

/- 维护管理的卫生标准。地下室维护管理须保持内部环境整洁无渗漏且符合空气和饮水卫生要求 -/
def basementSanitationMaintenance (coveredBasement cleanInterior noWaterLeakage airAndDrinkingWaterHygiene : Bool) : Bool :=
  coveredBasement && cleanInterior && noWaterLeakage && airAndDrinkingWaterHygiene

theorem basementSanitationMaintenanceBoundary :
    basementSanitationMaintenance true true true true = true ∧ basementSanitationMaintenance true true true false = false := by decide

example : basementSanitationMaintenance true true true true = true := by decide
example : basementSanitationMaintenance true true true false = false := by decide

end LocalLaw.«宁夏回族自治区».«银川市».«银川市防空地下室建设和管理办法».Extra2
