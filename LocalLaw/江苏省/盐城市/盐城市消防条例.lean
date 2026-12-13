import Std

/- 《盐城市消防条例》
盐城市人民代表大会常务委员会 · 索引公布日 2026-01-28，施行日 2026-04-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市消防条例»

/- 原文
第二十八条　县（市、区）人民政府应当将住宅专项维修资金不足的老旧小区消防安全纳入城乡建设、城市更新、民生实事等工作统筹推进。
-/

/- 老旧小区消防安全统筹。县（市、区）人民政府须统筹推进住宅专项维修资金不足的老旧小区消防安全，将其纳入城乡建设、城市更新、民生实事等工作。 -/
def oldCommunityDutyMet (countyGovernment oldCommunity insufficientSpecialFunds integratedWork : Bool) : Bool :=
  !(countyGovernment && oldCommunity && insufficientSpecialFunds) || integratedWork

theorem oldCommunityRequiresIntegratedWork :
    oldCommunityDutyMet true true true false = false := by
  decide

example : oldCommunityDutyMet true true true true = true := by decide
example : oldCommunityDutyMet true true false false = true := by decide

/- 原文
第四十条　市、县（市、区）人民政府及其有关部门应当结合重大节日、大型群众性活动等消防安全需要，按照规定组织消防监督检查。
消防救援部门应当根据本地区产业类型、集聚规模等，明确重点监管对象、重点监管区域，推广使用先进技术，加强消防安全指导和消防监督检查。
-/

/- 消防监督检查的政府组织义务。市、县（市、区）人民政府及其有关部门应当结合重大节日、大型群众性活动等消防安全需要，按照规定组织消防监督检查。模型限于第一款。 -/
def governmentInspectionDutyMet
    (responsibleAuthority holidayNeed massEventNeed otherSafetyNeed organized followedRules : Bool) : Bool :=
  !(responsibleAuthority && (holidayNeed || massEventNeed || otherSafetyNeed)) ||
    (organized && followedRules)

theorem massEventRequiresPrescribedInspection :
    governmentInspectionDutyMet true false true false true false = false := by
  decide

example : governmentInspectionDutyMet true true false false true true = true := by decide
example : governmentInspectionDutyMet true false false true false true = false := by decide

end LocalLaw.«江苏省».«盐城市».«盐城市消防条例»


/- 《盐城市消防条例》
盐城市人民代表大会常务委员会 · 索引公布日 2026-01-28，施行日 2026-04-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市消防条例».Extra26

/- 原文
第二十六条　锂电池生产、储存单位以及电化学储能单位、易燃易爆企业，应当建立健全消防安全风险分级管控、隐患排查治理、事故应急处置等消防安全管理体系，定期进行防火检查、防火巡查和消防设施检测。鼓励配置具有降温、洗消、防护等多功能的先进、高效的灭火器材。
-/

/- 所列单位日常消防管理职责。条列企业应建立分级风险管理及隐患排查应急处置体系，并定期检查巡查和检测 -/
def businessFireRiskManagement (listedEnterprise tieredRiskControl hazardManagement emergencySystem periodicReviews : Bool) : Bool :=
  listedEnterprise && tieredRiskControl && hazardManagement && emergencySystem && periodicReviews

theorem businessFireRiskManagementBoundary :
    businessFireRiskManagement true true true true true = true ∧ businessFireRiskManagement true true true true false = false := by decide

example : businessFireRiskManagement true true true true true = true := by decide
example : businessFireRiskManagement true true true true false = false := by decide

/- 原文
第三十五条　在执行火灾扑救任务或者应急救援任务的过程中，对占用、堵塞疏散通道、消防车通道、消防车登高操作场地以及妨碍消防设施使用的车辆和其他的障碍物，当事人不能及时清除的，消防救援部门可以依法予以清理。
-/

/- 应急任务中清障权限。执行扑救或者应急救援且当事人不能及时清除条列妨碍物时，消防救援部门可以依法清理 -/
def emergencyObstructionRemovalAuthority (fireRescueAgency suppressionTask emergencyRescueTask statutoryObstruction partyCanClearInTime : Bool) : Bool :=
  fireRescueAgency && (suppressionTask || emergencyRescueTask) && statutoryObstruction && !partyCanClearInTime

theorem emergencyObstructionRemovalAuthorityBoundary :
    emergencyObstructionRemovalAuthority true true true true false = true ∧ emergencyObstructionRemovalAuthority true true true true true = false := by decide

example : emergencyObstructionRemovalAuthority true true true true false = true := by decide
example : emergencyObstructionRemovalAuthority true true true true true = false := by decide

end LocalLaw.«江苏省».«盐城市».«盐城市消防条例».Extra26
