import Std

/- 《重庆市人民防空条例》
重庆市人民代表大会常务委员会 · 索引公布日 2010-07-30
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286962b12800
-/

namespace LocalLaw.«重庆市».«本级».«重庆市人民防空条例»

/- 原文
第一条　为加强人民防空建设，保护人民的生命和财产安全，根据《中华人民共和国人民防空法》，结合本市实际，制定本条例。
-/

/- 制定依据。依据人民防空法并结合本市实际。 -/
def ordinanceBasis (statutoryBasis localCircumstances : Bool) : Bool :=
  statutoryBasis && localCircumstances

theorem ordinanceBasisRequiresBoth (statutoryBasis localCircumstances : Bool)
    (h : ordinanceBasis statutoryBasis localCircumstances = true) : statutoryBasis = true ∧ localCircumstances = true := by
  simpa [ordinanceBasis, Bool.and_eq_true] using h

example : ordinanceBasis true true = true := by decide
example : ordinanceBasis true false = false := by decide

/- 原文
第四条　人民防空实行长期准备、重点建设、平战结合的方针，贯彻与经济建设协调发展、与城市建设相结合和战时防空与平时防灾、减灾、救灾相结合的原则。
本市渝中区、江北区、南岸区、九龙坡区、沙坪坝区、大渡口区、北碚区、渝北区、巴南区（以下简称市区）、县级以上人民政府所在城镇和重要经济目标是人民防空的重点。
设防城镇由市人民政府和同级军事机关确定。
-/

/- 与城市建设协调的原则。人民防空安排应贯彻与城市建设相结合原则。 -/
def coordinationCompliance (civilDefensePlan integratedWithCityPlanning : Bool) : Bool :=
  !civilDefensePlan || integratedWithCityPlanning

theorem coordinationComplianceRequiresIntegratedWithCityPlanning (integratedWithCityPlanning : Bool)
    (h : coordinationCompliance true integratedWithCityPlanning = true) : integratedWithCityPlanning = true := by
  simpa [coordinationCompliance] using h

example : coordinationCompliance true true = true := by decide
example : coordinationCompliance true false = false := by decide

/- 原文
第五条　县级以上人民政府和同级军事机关领导本行政区域的人民防空工作。
市人民防空主管部门统一管理全市人民防空工作，区县（自治县）人民防空主管部门负责管理本行政区域的人民防空工作。
市和区县（自治县）有关行政管理部门负责管理本职责范围内的人民防空工作。
-/

/- 区县主管部门管理职责。区县主管部门管理本行政区域内的人民防空工作。 -/
def countyManagementCompliance (localCivilDefenseWork managedByCountyDepartment : Bool) : Bool :=
  !localCivilDefenseWork || managedByCountyDepartment

theorem countyManagementComplianceRequiresManagedByCountyDepartment (managedByCountyDepartment : Bool)
    (h : countyManagementCompliance true managedByCountyDepartment = true) : managedByCountyDepartment = true := by
  simpa [countyManagementCompliance] using h

example : countyManagementCompliance true true = true := by decide
example : countyManagementCompliance true false = false := by decide

/- 原文
第六条　人民防空经费由中央、地方和社会共同负担。
县级以上人民政府负担的人民防空经费，列入地方财政预算。
社会负担的人民防空经费由有关单位按照国家和市人民政府的有关规定承担。
-/

/- 地方财政预算。县级以上政府负担的经费列入地方财政预算。 -/
def budgetCompliance (governmentFunded listedInLocalBudget : Bool) : Bool :=
  !governmentFunded || listedInLocalBudget

theorem budgetComplianceRequiresListedInLocalBudget (listedInLocalBudget : Bool)
    (h : budgetCompliance true listedInLocalBudget = true) : listedInLocalBudget = true := by
  simpa [budgetCompliance] using h

example : budgetCompliance true true = true := by decide
example : budgetCompliance true false = false := by decide

/- 原文
第七条　人民防空设施建设及开发利用，享受国家、市人民政府规定的优惠政策。
鼓励企业事业单位、社会团体和个人，以多种方式投资建设和利用人民防空设施，其所有权和收益归投资者。
-/

/- 民间投资收益。鼓励的设施投资所产生的收益归投资者。 -/
def revenueCompliance (investmentRevenue belongsToInvestor : Bool) : Bool :=
  !investmentRevenue || belongsToInvestor

theorem revenueComplianceRequiresBelongsToInvestor (belongsToInvestor : Bool)
    (h : revenueCompliance true belongsToInvestor = true) : belongsToInvestor = true := by
  simpa [revenueCompliance] using h

example : revenueCompliance true true = true := by decide
example : revenueCompliance true false = false := by decide

/- 原文
第八条　本市一切组织和个人，有得到人民防空保护、接受人民防空教育与训练、检举控告违反人民防空行为的权利和参加人民防空建设、保护人民防空设施、执行人民防空勤务的义务。
-/

/- 检举控告权。组织和个人有权检举控告违反人民防空规定的行为。 -/
def reportRightCompliance (coveredReporter mayReportViolation : Bool) : Bool :=
  !coveredReporter || mayReportViolation

theorem reportRightComplianceRequiresMayReportViolation (mayReportViolation : Bool)
    (h : reportRightCompliance true mayReportViolation = true) : mayReportViolation = true := by
  simpa [reportRightCompliance] using h

example : reportRightCompliance true true = true := by decide
example : reportRightCompliance true false = false := by decide

/- 原文
第九条　县级以上人民政府编制城市总体规划和确定国民经济布局，必须同时编制人民防空建设规划、确定人民防空布局。
-/

/- 规划编制程序。县级以上政府编制城市总体规划时同时编制人民防空建设规划。 -/
def planningCompliance (cityMasterPlanPrepared civilDefensePlanPrepared : Bool) : Bool :=
  !cityMasterPlanPrepared || civilDefensePlanPrepared

theorem planningComplianceRequiresCivilDefensePlanPrepared (civilDefensePlanPrepared : Bool)
    (h : planningCompliance true civilDefensePlanPrepared = true) : civilDefensePlanPrepared = true := by
  simpa [planningCompliance] using h

example : planningCompliance true true = true := by decide
example : planningCompliance true false = false := by decide

/- 原文
第十条　人民防空建设规划由全市人民防空建设总体规划、分区规划和控制性详细规划组成。按专业分为工程、通信、警报、人口疏散基地建设规划、重要经济目标防护规划。
-/

/- 规划层级。总体规划属于人民防空建设规划的组成部分。 -/
def masterPlanClassification (citywideMasterPlan partOfConstructionPlanning : Bool) : Bool :=
  !citywideMasterPlan || partOfConstructionPlanning

theorem masterPlanClassificationRequiresPartOfConstructionPlanning (partOfConstructionPlanning : Bool)
    (h : masterPlanClassification true partOfConstructionPlanning = true) : partOfConstructionPlanning = true := by
  simpa [masterPlanClassification] using h

example : masterPlanClassification true true = true := by decide
example : masterPlanClassification true false = false := by decide

/- 原文
第十二条　人民防空建设规划方案实行分级审批，纳入城市规划管理。
全市人民防空建设总体规划和重点区域控制性详细规划由市人民防空主管部门组织编制，经市人民政府和大军区审查后，报国家人民防空主管部门审批。人民防空建设分区规划和控制性详细规划由所在区县（自治县）人民防空主管部门组织编制，经同级人民政府审查后，报市人民防空主管部门和市规划行政管理部门审批。
-/

/- 规划管理。人民防空建设规划方案纳入城市规划管理。 -/
def planningManagementCompliance (civilDefensePlanningProposal includedInUrbanPlanning : Bool) : Bool :=
  !civilDefensePlanningProposal || includedInUrbanPlanning

theorem planningManagementComplianceRequiresIncludedInUrbanPlanning (includedInUrbanPlanning : Bool)
    (h : planningManagementCompliance true includedInUrbanPlanning = true) : includedInUrbanPlanning = true := by
  simpa [planningManagementCompliance] using h

example : planningManagementCompliance true true = true := by decide
example : planningManagementCompliance true false = false := by decide

/- 原文
第十三条　经批准的各项人民防空建设规划，任何单位和个人不得擅自改变。确需改变的应按规定程序报批。
-/

/- 已批规划变更。确需改变已批准规划时依程序报批。 -/
def amendmentCompliance (approvedPlanNeedsChange submittedForApproval : Bool) : Bool :=
  !approvedPlanNeedsChange || submittedForApproval

theorem amendmentComplianceRequiresSubmittedForApproval (submittedForApproval : Bool)
    (h : amendmentCompliance true submittedForApproval = true) : submittedForApproval = true := by
  simpa [amendmentCompliance] using h

example : amendmentCompliance true true = true := by decide
example : amendmentCompliance true false = false := by decide

/- 原文
第十五条　城市地下空间开发和供水、供电、供气、交通、通信等基础设施的建设，重要物资储备工程和重要经济目标的选址、建设，应当兼顾人民防空建设的要求，修建保障战时供应、生产的防护设施。
纳入城市建设规划和有关专业规划的人民防空配套建设项目，由同级人民政府分别列入基本建设、城市建设计划并予以实施。
-/

/- 配套项目计划。同级政府把纳入相关规划的配套项目列入建设计划。 -/
def projectPlanningCompliance (ancillaryProjectInPlan listedInGovernmentConstructionPlan : Bool) : Bool :=
  !ancillaryProjectInPlan || listedInGovernmentConstructionPlan

theorem projectPlanningComplianceRequiresListedInGovernmentConstructionPlan (listedInGovernmentConstructionPlan : Bool)
    (h : projectPlanningCompliance true listedInGovernmentConstructionPlan = true) : listedInGovernmentConstructionPlan = true := by
  simpa [projectPlanningCompliance] using h

example : projectPlanningCompliance true true = true := by decide
example : projectPlanningCompliance true false = false := by decide

/- 原文
第十六条　人民防空建设项目计划按下列规定审批，并报上一级人民防空主管部门备案：
（一）建筑面积八百平方米以上的单建式人民防空工程，重要经济目标的投资在二百万元以上的防护工程，新建人民防空通信站、警报台，市级机关的疏散基地建设，由市人民防空主管部门审批。其中按规定由国家人民防空主管部门审批的应报国家人民防空主管部门批准；
（二）建筑面积在八百平方米以下的单建式人民防空工程，重要经济目标的投资在二百万元以下的防护工程，区县（自治县）级机关、辖区街道及行政区域内有关单位的疏散基地建设，由所在区县（自治县）人民防空主管部门审批；
（三）市区结合民用建筑修建防空地下室，由市人民防空主管部门审批；其他区县（自治县）结合民用建筑修建防空地下室由所在区县（自治县）人民防空主管部门审批。
-/

/- 项目审批后的备案。建设项目计划审批后报上一级人民防空主管部门备案。 -/
def projectFilingCompliance (projectPlanApproved filedWithSuperiorDepartment : Bool) : Bool :=
  !projectPlanApproved || filedWithSuperiorDepartment

theorem projectFilingComplianceRequiresFiledWithSuperiorDepartment (filedWithSuperiorDepartment : Bool)
    (h : projectFilingCompliance true filedWithSuperiorDepartment = true) : filedWithSuperiorDepartment = true := by
  simpa [projectFilingCompliance] using h

example : projectFilingCompliance true true = true := by decide
example : projectFilingCompliance true false = false := by decide

/- 原文
第二十二条　人民防空工程的竣工验收，由人民防空主管部门按国家和市有关规定组织或参加验收。
人民防空工程验收不合格的必须限期整改合格，未经验收或验收不合格的不得投入使用。
-/

/- 工程投入使用。投入使用前须验收合格。 -/
def useCompliance (putIntoUse passedAcceptance : Bool) : Bool :=
  !putIntoUse || passedAcceptance

theorem useComplianceRequiresPassedAcceptance (passedAcceptance : Bool)
    (h : useCompliance true passedAcceptance = true) : passedAcceptance = true := by
  simpa [useCompliance] using h

example : useCompliance true true = true := by decide
example : useCompliance true false = false := by decide

/- 原文
第三十条　人民防空通信、警报设施的维护按国家有关人民防空通信、警报设施维护管理规定执行。
人民防空通信、警报设施平时可以为党政机关和抢险救灾服务，也可为社会组织、人民群众提供服务。
-/

/- 平时公共服务。相关设施平时可为抢险救灾服务。 -/
def reliefServiceCompliance (peacetimeDisasterReliefService servicePermitted : Bool) : Bool :=
  !peacetimeDisasterReliefService || servicePermitted

theorem reliefServiceComplianceRequiresServicePermitted (servicePermitted : Bool)
    (h : reliefServiceCompliance true servicePermitted = true) : servicePermitted = true := by
  simpa [reliefServiceCompliance] using h

example : reliefServiceCompliance true true = true := by decide
example : reliefServiceCompliance true false = false := by decide

/- 原文
第三十二条　人民防空资产的报损、报废、拆除按下列规定报批：
（一）建筑面积在一千五百平方米以上的人民防空工程、市人民防空指挥工程，以及价值在五百万元以上的其他人民防空资产，由市人民防空主管部门提出初审意见，报国家人民防空主管部门审批，并报国家国有资产管理部门备案；
（二）建筑面积在一千五百平方米以下的人民防空工程、本级人民防空指挥工程，以及价值在五百万元以下的其他人民防空资产，由所在县以上人民防空主管部门提出初审意见，报市人民防空主管部门审批，并报国家人民防空主管部门和市国有资产管理部门备案；
（三）建筑面积在四百平方米以下的人民防空工程或价值在一百万元以下的其他人民防空资产，由所在县以上人民防空主管部门审批，报市人民防空主管部门和同级国有资产管理部门备案。
-/

/- 国家级审批后的国资备案。第一项由国家人民防空主管部门审批的处置报国家国资管理部门备案。 -/
def nationalAssetFilingCompliance (disposalUnderFirstItem filedWithNationalAssetsDepartment : Bool) : Bool :=
  !disposalUnderFirstItem || filedWithNationalAssetsDepartment

theorem nationalAssetFilingComplianceRequiresFiledWithNationalAssetsDepartment (filedWithNationalAssetsDepartment : Bool)
    (h : nationalAssetFilingCompliance true filedWithNationalAssetsDepartment = true) : filedWithNationalAssetsDepartment = true := by
  simpa [nationalAssetFilingCompliance] using h

example : nationalAssetFilingCompliance true true = true := by decide
example : nationalAssetFilingCompliance true false = false := by decide

/- 原文
第三十三条　人民防空经费按照国家人民防空财务管理规定纳入人民防空建设计划管理，并接受同级财政、审计机关的监督、检查。
-/

/- 财政与审计监督。有关经费同时接受同级财政与审计机关的监督检查。 -/
def financialOversight (financeOversight auditOversight : Bool) : Bool :=
  financeOversight && auditOversight

theorem financialOversightRequiresBoth (financeOversight auditOversight : Bool)
    (h : financialOversight financeOversight auditOversight = true) : financeOversight = true ∧ auditOversight = true := by
  simpa [financialOversight, Bool.and_eq_true] using h

example : financialOversight true true = true := by decide
example : financialOversight true false = false := by decide

/- 原文
第三十四条　各级人民防空主管部门按照各级人民政府规定的职责组织、管理本行政区域的人民防空工作。
电信、电力、城建、卫生、交通运输等专业管理部门和大中型企业、重要科研机构、大专院校以及设防城镇的街道办事处和镇人民政府，应当设立人民防空工作机构或配备专（兼）职工作人员，负责本系统、本单位、本职责范围内的人民防空工作。
-/

/- 行政区域工作管理。各级主管部门按本级政府规定的职责组织管理本辖区工作。 -/
def departmentCompliance (organizesLocalWork withinAssignedResponsibilities : Bool) : Bool :=
  !organizesLocalWork || withinAssignedResponsibilities

theorem departmentComplianceRequiresWithinAssignedResponsibilities (withinAssignedResponsibilities : Bool)
    (h : departmentCompliance true withinAssignedResponsibilities = true) : withinAssignedResponsibilities = true := by
  simpa [departmentCompliance] using h

example : departmentCompliance true true = true := by decide
example : departmentCompliance true false = false := by decide

/- 原文
第四十条　违反本条例的行政处罚，由县级以上人民政府人民防空主管部门统一实施，有关执法部门应当支持、配合。
-/

/- 行政处罚实施机关。行政处罚由县级以上政府人民防空主管部门统一实施。 -/
def penaltyIssuerCompliance (penaltyUnderOrdinance issuedByCompetentDepartment : Bool) : Bool :=
  !penaltyUnderOrdinance || issuedByCompetentDepartment

theorem penaltyIssuerComplianceRequiresIssuedByCompetentDepartment (issuedByCompetentDepartment : Bool)
    (h : penaltyIssuerCompliance true issuedByCompetentDepartment = true) : issuedByCompetentDepartment = true := by
  simpa [penaltyIssuerCompliance] using h

example : penaltyIssuerCompliance true true = true := by decide
example : penaltyIssuerCompliance true false = false := by decide

/- 原文
第四十一条　设防城镇新建民用建筑，违反规定不修建防空地下室、又不缴纳易地人民防空工程建设费的，除对当事人给予警告、责令其限期补建或补缴易地人民防空工程建设费外，可并处应建防空地下室造价百分之五最高不超过十万元的罚款。
-/

/- 违规时补正。未依规建设且未缴费的，责令限期补建或者补缴。 -/
def correctionCompliance (bothConstructionAndPaymentMissing orderedToBuildOrPay : Bool) : Bool :=
  !bothConstructionAndPaymentMissing || orderedToBuildOrPay

theorem correctionComplianceRequiresOrderedToBuildOrPay (orderedToBuildOrPay : Bool)
    (h : correctionCompliance true orderedToBuildOrPay = true) : orderedToBuildOrPay = true := by
  simpa [correctionCompliance] using h

example : correctionCompliance true true = true := by decide
example : correctionCompliance true false = false := by decide

/- 原文
第四十四条　有下列违法行为之一的，依照《中华人民共和国治安管理处罚法》的规定处理；构成犯罪的，依法追究刑事责任：
（一）故意破坏人民防空设备、设施或者利用人民防空设备设施进行违法活动的；
（二）在人民防空工程内生产、储存、销售危险品的；
（三）拒绝、阻碍行政执法人员执行公务的。
-/

/- 阻碍行政执法。拒绝或阻碍行政执法人员执行公务依法作治安处理。 -/
def enforcementObstructionCompliance (obstructionOfOfficials publicOrderProcedure : Bool) : Bool :=
  !obstructionOfOfficials || publicOrderProcedure

theorem enforcementObstructionComplianceRequiresPublicOrderProcedure (publicOrderProcedure : Bool)
    (h : enforcementObstructionCompliance true publicOrderProcedure = true) : publicOrderProcedure = true := by
  simpa [enforcementObstructionCompliance] using h

example : enforcementObstructionCompliance true true = true := by decide
example : enforcementObstructionCompliance true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市人民防空条例»


/- 《重庆市人民防空条例》
重庆市人民代表大会常务委员会 · 索引公布日 2010-07-30
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286962b12800
-/

namespace LocalLaw.«重庆市».«本级».«重庆市人民防空条例».Extra2

/- 原文
第二条　人民防空是国家根据国防需要，动员、组织群众防范和减轻空袭危害采取的防护措施。主要包括修建人民防空工程和通信、警报设施，对重要经济目标的防护，组建群众防空组织，开展群众防空教育，做好疏散准备等。
-/

/- 公共防护措施定义。国家按国防需要动员组织群众开展减轻空袭危害的公共防护。模型只核对目的及行政组织。 -/
def civilAirDefenseAdministrativeScope (nationallyOrganized publicParticipation preventsOrReducesHarmToCivilians : Bool) : Bool :=
  nationallyOrganized && publicParticipation && preventsOrReducesHarmToCivilians

theorem civilAirDefenseAdministrativeScopeIff (nationallyOrganized publicParticipation preventsOrReducesHarmToCivilians : Bool) :
    civilAirDefenseAdministrativeScope nationallyOrganized publicParticipation preventsOrReducesHarmToCivilians = true ↔ nationallyOrganized = true ∧ publicParticipation = true ∧ preventsOrReducesHarmToCivilians = true := by
  simp [civilAirDefenseAdministrativeScope, Bool.and_eq_true, and_assoc]

example : civilAirDefenseAdministrativeScope true true true = true := by decide
example : civilAirDefenseAdministrativeScope false true true = false := by decide
example : civilAirDefenseAdministrativeScope true false true = false := by decide
example : civilAirDefenseAdministrativeScope true true false = false := by decide

/- 原文
第二十四条　人民防空警报台由市人民防空主管部门根据规划设立，区县（自治县）人民防空主管部门负责组织实施，有设台任务的单位按规定进行安装。
安装人民防空通信、警报设施，有关单位或个人应当提供方便，不得阻挠。
-/

/- 地方机关和相关单位的行政分工。仅核对市主管部门依规划履职、区县组织实施和相关单位按规定配合，不涉及操作细节。 -/
def civilWarningAuthorityResponsibilities (coveredWarningInstallationProject cityAuthorityFollowsPlan countyAuthorityOrganizes assignedUnitPerformsDuty relatedPersonsFacilitate : Bool) : Bool :=
  !(coveredWarningInstallationProject) || (cityAuthorityFollowsPlan && countyAuthorityOrganizes && assignedUnitPerformsDuty && relatedPersonsFacilitate)
theorem civilWarningAuthorityResponsibilitiesRequired (cityAuthorityFollowsPlan countyAuthorityOrganizes assignedUnitPerformsDuty relatedPersonsFacilitate : Bool) :
    civilWarningAuthorityResponsibilities true cityAuthorityFollowsPlan countyAuthorityOrganizes assignedUnitPerformsDuty relatedPersonsFacilitate = true ↔ cityAuthorityFollowsPlan = true ∧ countyAuthorityOrganizes = true ∧ assignedUnitPerformsDuty = true ∧ relatedPersonsFacilitate = true := by
  simp [civilWarningAuthorityResponsibilities, Bool.and_eq_true, and_assoc]
example : civilWarningAuthorityResponsibilities true true true true true = true := by decide
example : civilWarningAuthorityResponsibilities true false true true true = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市人民防空条例».Extra2
