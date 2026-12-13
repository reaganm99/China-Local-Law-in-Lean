import Std

/- 《银川市人民防空警报通信管理条例》
银川市人民代表大会常务委员会 · 施行日 2005-09-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638fdeb5c851ae
-/

namespace LocalLaw.«宁夏回族自治区».«银川市».«银川市人民防空警报通信管理条例»

/- 原文
第一条　为了加强人民防空警报通信建设与管理，保障人民防空警报通信畅通、准确、迅速，保护公民生命和财产安全，根据《中华人民共和国人民防空法》、《宁夏回族自治区实施〈中华人民共和国人民防空法〉办法》，结合本市实际，制定本条例。
-/

/- 立法目的中的公民权益。条例以保护公民生命和财产安全为目的。 -/
def civilProtectionPurposes1 (life property : Bool) : Bool :=
  life && property

theorem civilProtectionPurposes1_applies : civilProtectionPurposes1 true true = true := by decide

example : civilProtectionPurposes1 true true = true := by decide
example : civilProtectionPurposes1 true false = false := by decide

/- 原文
第二条　凡在本市行政区域内进行人民防空警报通信设施建设、维护、管理、警报信号发放、通信保障活动的，应当遵守本条例。
-/

/- 地域与活动范围。本市行政区域内开展条文所列活动时适用。 -/
def territorialApplicability2 (withinCity listedActivity : Bool) : Bool :=
  withinCity && listedActivity

theorem territorialApplicability2_applies : territorialApplicability2 true true = true := by decide

example : territorialApplicability2 true true = true := by decide
example : territorialApplicability2 false true = false := by decide

/- 原文
第三条　本条例所称人民防空警报通信（以下简称防空警报通信），是指用于传递和发放防空、防灾警报信号的通信。
本条例所称人民防空警报通信设施（以下简称防空警报通信设施），是指发放警报报知信号的基础设施，包括警报器、通信和控制设备及相关的通信、供电线路和构筑物等附属设施。
-/

/- 术语所指的用途。通信包括用于传递和发放防灾警报信号的通信。 -/
def disasterWarningCommunication (conveysIssuesDisasterWarnings otherPurposeOnly : Bool) : Bool :=
  conveysIssuesDisasterWarnings && !otherPurposeOnly

theorem disasterWarningCommunication_applies : disasterWarningCommunication true false = true := by decide

example : disasterWarningCommunication true false = true := by decide
example : disasterWarningCommunication false true = false := by decide

/- 原文
第五条　防空警报通信设施管理实行统一规划、分级管理、社会化管护。
-/

/- 设施管理制度。管理实行统一规划、分级管理和社会化管护。 -/
def managementPrinciplesMet5 (unifiedPlan tieredManagement socialMaintenance : Bool) : Bool :=
  unifiedPlan && tieredManagement && socialMaintenance

theorem managementPrinciplesMet5_applies : managementPrinciplesMet5 true true true = true := by decide

example : managementPrinciplesMet5 true true true = true := by decide
example : managementPrinciplesMet5 true false true = false := by decide

/- 原文
第六条　防空警报通信战时为防空袭提供通信保障，平时为抢险救灾和应付突发事件提供应急服务。
-/

/- 平时应急服务。平时为抢险救灾和应对突发事件提供应急服务。 -/
def peacetimeEmergencyPurpose (peacetime disasterRelief emergencyResponse : Bool) : Bool :=
  peacetime && (disasterRelief || emergencyResponse)

theorem peacetimeEmergencyPurpose_applies : peacetimeEmergencyPurpose true true false = true := by decide

example : peacetimeEmergencyPurpose true true false = true := by decide
example : peacetimeEmergencyPurpose false true false = false := by decide

/- 原文
第十条　按照防空警报通信设施建设方案，需要安装防空警报通信设施的建设工程，建设单位应当将防空警报通信设施纳入工程建设施工方案。警报器的安装基础、电力线路、终端控制线路应当按照国家规定的技术要求与主体工程同步建设。
-/

/- 纳入工程施工方案。按建设方案需要安装设施时，建设单位应纳入工程施工方案。 -/
def constructionPlanInclusion (schemeRequiresInstallation includedInPlan : Bool) : Bool :=
  schemeRequiresInstallation && includedInPlan

theorem constructionPlanInclusion_applies : constructionPlanInclusion true true = true := by decide

example : constructionPlanInclusion true true = true := by decide
example : constructionPlanInclusion true false = false := by decide

/- 原文
第十二条　市、县（市）人民防空主管部门应当按照防空警报通信建设方案和国家规定的技术和质量要求，组织防空警报通信设施的安装，有关单位和个人应当予以配合，不得拒绝、阻挠。
-/

/- 主管部门组织安装。市或县（市）主管部门按照建设方案组织安装。 -/
def responsibleInstallationAuthority (municipal county followsScheme : Bool) : Bool :=
  (municipal || county) && followsScheme

theorem responsibleInstallationAuthority_applies : responsibleInstallationAuthority false true true = true := by decide

example : responsibleInstallationAuthority false true true = true := by decide
example : responsibleInstallationAuthority false false true = false := by decide

/- 原文
第十三条　防空警报通信设施安装竣工后，由市、县（市）人民防空主管部门组织验收。
-/

/- 竣工验收。安装竣工后由市、县（市）主管部门组织验收。 -/
def acceptanceProcedure13 (completed municipalAuthority countyAuthority : Bool) : Bool :=
  completed && (municipalAuthority || countyAuthority)

theorem acceptanceProcedure13_applies : acceptanceProcedure13 true false true = true := by decide

example : acceptanceProcedure13 true false true = true := by decide
example : acceptanceProcedure13 true false false = false := by decide

/- 原文
第十五条　设有防空警报通信设施的单位，应当建立防空警报通信设施维护管理档案，指定专人负责防空警报通信设施的日常维护管理，定期检测防空警报通信设施性能，发现可能影响防空警报通信设施正常使用的，应当采取必要的措施并及时报告市、县（市）人民防空主管部门。
市、县（市）人民防空主管部门应当加强对防空警报通信设施维护管理工作的监督检查。
-/

/- 维护管理档案。设有设施的单位应建立维护管理档案并指定负责日常维护管理人员。 -/
def recordsAndStaffInPlace15 (hostsFacilities keepsRecords designatesStaff : Bool) : Bool :=
  hostsFacilities && keepsRecords && designatesStaff

theorem recordsAndStaffInPlace15_applies : recordsAndStaffInPlace15 true true true = true := by decide

example : recordsAndStaffInPlace15 true true true = true := by decide
example : recordsAndStaffInPlace15 true false true = false := by decide

/- 原文
第十七条　从事其他活动，可能影响防空警报通信设施安全的，行为人应当提前向市、县（市）人民防空主管部门报告，并采取防护措施；损毁防空警报、通信设施的，行为人应当修复或者予以赔偿。
-/

/- 损毁责任。行为人损毁相关设施的，应修复或赔偿。 -/
def damageRemedySatisfied17 (causedDamage repaired compensated : Bool) : Bool :=
  causedDamage && (repaired || compensated)

theorem damageRemedySatisfied17_applies : damageRemedySatisfied17 true false true = true := by decide

example : damageRemedySatisfied17 true false true = true := by decide
example : damageRemedySatisfied17 true false false = false := by decide

/- 原文
第十九条　平时发生重大自然灾害、大面积有毒气体泄露或者其它区域性重大突发事件时，警报信号的发放由市、县（市）人民政府决定。
-/

/- 平时重大自然灾害时的决策主体。平时发生重大自然灾害时，由市或者县（市）人民政府决定警报信号发放。 -/
def civilDisasterDecisionAuthority (peacetime majorNaturalDisaster municipalGovernment countyGovernment : Bool) : Bool :=
  peacetime && majorNaturalDisaster && (municipalGovernment || countyGovernment)

theorem civilDisasterDecisionAuthority_applies : civilDisasterDecisionAuthority true true false true = true := by decide

example : civilDisasterDecisionAuthority true true false true = true := by decide
example : civilDisasterDecisionAuthority true true false false = false := by decide

/- 原文
第二十条　监狱、机场、大型厂矿等设有防空警报设施的重点防护单位，应当制定本单位鸣放警报信号预案，报市、县（市）人民防空主管部门备案。
发生火灾、爆炸、化学危害事故等重大突发性事件时，确需鸣放警报且符合警报信号发放预案要求的，重点防护单位可以先行鸣放，同时报市、县（市）人民防空主管部门备案。
-/

/- 预案报备。适用本条的重点防护单位应当制定本单位的预案并报主管部门备案。 -/
def contingencyPlanFiled (coveredUnit adoptedPlan filedWithAuthority : Bool) : Bool :=
  coveredUnit && adoptedPlan && filedWithAuthority

theorem contingencyPlanFiled_applies : contingencyPlanFiled true true true = true := by decide

example : contingencyPlanFiled true true true = true := by decide
example : contingencyPlanFiled true true false = false := by decide

/- 原文
第二十二条　市、县（市）人民防空主管部门负责组织实施警报信号发放工作：通信、广播、电视系统以及设有防空警报通信设施的单位接到发放警报信号的命令后，应当按规定实时发放，不得延误。
-/

/- 组织实施权限。由市或县（市）主管部门负责组织实施。 -/
def responsibleImplementingAuthority (municipal county : Bool) : Bool :=
  municipal || county

theorem responsibleImplementingAuthority_applies : responsibleImplementingAuthority false true = true := by decide

example : responsibleImplementingAuthority false true = true := by decide
example : responsibleImplementingAuthority false false = false := by decide

/- 原文
第二十三条　用于人民防空通信的专用频率和防空警报音响信号，任何组织或者个人不得占用、混同。
防空通信警报所需无线电专用频率由无线电管理部门予以保障。
-/

/- 行政主管职责。所需无线电专用频率由无线电管理部门予以保障。 -/
def frequencyAdministrationDuty (dedicatedFrequencyNeeded radioAdministration : Bool) : Bool :=
  dedicatedFrequencyNeeded && radioAdministration

theorem frequencyAdministrationDuty_applies : frequencyAdministrationDuty true true = true := by decide

example : frequencyAdministrationDuty true true = true := by decide
example : frequencyAdministrationDuty true false = false := by decide

/- 原文
第二十五条　擅自鸣放警报信号、扰乱社会秩序的，由公安机关依法予以处罚。
-/

/- 行政处罚。擅自鸣放且扰乱社会秩序，由公安机关依法处罚。 -/
def publicOrderPenaltyGround25 (unauthorized disturbedOrder : Bool) : Bool :=
  unauthorized && disturbedOrder

theorem publicOrderPenaltyGround25_applies : publicOrderPenaltyGround25 true true = true := by decide

example : publicOrderPenaltyGround25 true true = true := by decide
example : publicOrderPenaltyGround25 true false = false := by decide

/- 原文
第二十六条　人民防空主管部门的工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管部门给予行政处分，构成犯罪的，依法追究刑事责任。
-/

/- 工作人员处分。工作人员玩忽职守、滥用职权或徇私舞弊之一构成行政处分事由。 -/
def officialDisciplineGround26 (neglect abuse favoritism : Bool) : Bool :=
  neglect || abuse || favoritism

theorem officialDisciplineGround26_applies : officialDisciplineGround26 false true false = true := by decide

example : officialDisciplineGround26 false true false = true := by decide
example : officialDisciplineGround26 false false false = false := by decide

/- 原文
第二十七条　当事人对行政处罚决定不服的，可依法申请行政复议或者提起行政诉讼。
-/

/- 行政救济。当事人对行政处罚决定不服时，可依法申请复议或提起行政诉讼。 -/
def choosesAvailableRemedy27 (contestsPenalty reconsideration litigation : Bool) : Bool :=
  contestsPenalty && (reconsideration || litigation)

theorem choosesAvailableRemedy27_applies : choosesAvailableRemedy27 true false true = true := by decide

example : choosesAvailableRemedy27 true false true = true := by decide
example : choosesAvailableRemedy27 true false false = false := by decide

end LocalLaw.«宁夏回族自治区».«银川市».«银川市人民防空警报通信管理条例»


/- 《银川市人民防空警报通信管理条例》
银川市人民代表大会常务委员会 · 施行日 2005-09-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638fdeb5c851ae
-/

namespace LocalLaw.«宁夏回族自治区».«银川市».«银川市人民防空警报通信管理条例».Extra4

/- 原文
第四条　防空警报通信建设实行长期准备、重点建设、平战结合的方针。
-/

/- 警报通信建设方针。实行长期准备、重点建设、平战结合 -/
def civilDefenseCommunicationPlanningPrinciples (longTermPreparation prioritizedConstruction combinedPeacetimeAndEmergencyPlanning : Bool) : Bool :=
  longTermPreparation && prioritizedConstruction && combinedPeacetimeAndEmergencyPlanning

theorem civilDefenseCommunicationPlanningPrinciplesBoundary :
    civilDefenseCommunicationPlanningPrinciples true true true = true ∧ civilDefenseCommunicationPlanningPrinciples true true false = false := by decide

example : civilDefenseCommunicationPlanningPrinciples true true true = true := by decide
example : civilDefenseCommunicationPlanningPrinciples true true false = false := by decide

/- 原文
第十八条　战时防空警报信号的发放由市人民防空指挥部决定。
-/

/- 警报发布的法定决策机关。战时防空警报信号由市人民防空指挥部决定 -/
def wartimeAlarmDecisionAuthority (wartimeAlarmIssue municipalCivilDefenseCommand : Bool) : Bool :=
  wartimeAlarmIssue && municipalCivilDefenseCommand

theorem wartimeAlarmDecisionAuthorityBoundary :
    wartimeAlarmDecisionAuthority true true = true ∧ wartimeAlarmDecisionAuthority true false = false := by decide

example : wartimeAlarmDecisionAuthority true true = true := by decide
example : wartimeAlarmDecisionAuthority true false = false := by decide

end LocalLaw.«宁夏回族自治区».«银川市».«银川市人民防空警报通信管理条例».Extra4
