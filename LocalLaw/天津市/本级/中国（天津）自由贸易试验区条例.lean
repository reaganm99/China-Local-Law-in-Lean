import Std

/- 《中国（天津）自由贸易试验区条例》
天津市人民代表大会常务委员会 · 索引公布日 2022-09-27，施行日 2022-09-27
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
-/

namespace LocalLaw.«天津市».«中国（天津）自由贸易试验区条例»

/- 原文
第二十九条　在自贸试验区内注册的快递物流企业符合规定条件的，经市邮政管理部门批准，可以从事国际快递业务经营。
自贸试验区支持经营国际快递业务的企业通过自营、合资、并购和联盟等方式拓展国际寄递物流网络，增强服务跨境电商能力。
-/

/- 第一款国际快递业务经营。对自贸试验区内注册的快递物流企业，经营许可条件包括符合规定条件并经市邮政管理部门批准 -/
def internationalExpressConditions (zoneRegistration prescribedConditions postalApproval : Bool) : Bool :=
  zoneRegistration && prescribedConditions && postalApproval

theorem internationalExpressAfterApproval (approved : Bool) :
    internationalExpressConditions true true approved = approved := by
  cases approved <;> rfl

example : internationalExpressConditions true true true = true := rfl
example : internationalExpressConditions true false true = false := rfl

end LocalLaw.«天津市».«中国（天津）自由贸易试验区条例»


/- 《中国（天津）自由贸易试验区条例》
天津市人民代表大会常务委员会 · 索引公布日 2022-09-27，施行日 2022-09-27
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
-/

namespace LocalLaw.«天津市».«本级».«中国（天津）自由贸易试验区条例».Extra3

/- 原文
第三条　自贸试验区以制度创新为核心，加快政府职能转变，扩大投资领域开放，推动贸易转型升级，深化金融领域开放创新，建立与国际贸易投资规则相衔接的制度框架和监管模式。
-/

/- 自贸区制度建设原则。制度创新、职能转变、投资金融开放和国际规则衔接相结合 -/
def freeTradeGovernanceFramework (institutionalInnovation governmentFunctionReform investmentAndFinancialOpening alignedWithInternationalTradeRules : Bool) : Bool :=
  institutionalInnovation && governmentFunctionReform && investmentAndFinancialOpening && alignedWithInternationalTradeRules

theorem freeTradeGovernanceFrameworkBoundary :
    freeTradeGovernanceFramework true true true true = true ∧ freeTradeGovernanceFramework true true true false = false := by decide

example : freeTradeGovernanceFramework true true true true = true := by decide
example : freeTradeGovernanceFramework true true true false = false := by decide

/- 原文
第八条　中国（天津）自由贸易试验区推进工作领导小组，负责领导自贸试验区整体改革工作，研究决定自贸试验区改革的重大事项。
-/

/- 推进领导小组整体改革职权。领导自贸区整体改革并研究决定改革重大事项 -/
def freeTradeZoneLeadership (freeTradeZoneLeadingGroup overallReformLeadership majorReformDecision : Bool) : Bool :=
  freeTradeZoneLeadingGroup && (overallReformLeadership || majorReformDecision)

theorem freeTradeZoneLeadershipBoundary :
    freeTradeZoneLeadership true true true = true ∧ freeTradeZoneLeadership false true true = false := by decide

example : freeTradeZoneLeadership true true true = true := by decide
example : freeTradeZoneLeadership false true true = false := by decide

/- 原文
第二十四条　自贸试验区实行国际贸易“单一窗口”管理服务模式，实施贸易数据协同、简化和标准化，拓展符合自贸试验区创新发展的特色业务服务功能，加快推进“单一窗口”功能覆盖海运和贸易全链条，推动运输和通关便利化、一体化，推进“单一窗口”与“一带一路”沿线国家和地区口岸信息互换和服务共享。
-/

/- 国际贸易单一窗口行政服务。实施单一窗口，推进贸易数据协同、简化和标准化 -/
def singleTradeWindowService (freeTradeZone singleTradeWindow coordinatedTradeData simplifiedAndStandardized : Bool) : Bool :=
  freeTradeZone && singleTradeWindow && coordinatedTradeData && simplifiedAndStandardized

theorem singleTradeWindowServiceBoundary :
    singleTradeWindowService true true true true = true ∧ singleTradeWindowService true true true false = false := by decide

example : singleTradeWindowService true true true true = true := by decide
example : singleTradeWindowService true true true false = false := by decide

/- 原文
第三十一条　在自贸试验区海关特殊监管区域实施“一线放开”、“二线安全高效管住”的通关监管服务模式。
自贸试验区海关特殊监管区域支持研发、加工、制造、再制造、检测、维修、货物存储、物流分拨、融资租赁、跨境电商、商品展示、国际转口贸易、国际中转、港口作业、期货保税交割等业态发展。
推动自贸试验区与海关特殊监管区域统筹发展，支持将自贸试验区中与海关特殊监管区域相关的改革试点经验，经政策评估后，优先复制到自贸试验区以及自贸试验区外的本市其他综合保税区。
-/

/- 海关特殊监管改革试点推广条件。与特殊监管区域相关试点通过政策评估后优先在试验区或其他综合保税区复制 -/
def customsPilotPolicyReplication (reformTrialRelatedToSpecialCustomsArea policyEvaluated freeTradeZoneDestination otherLocalBondedZone : Bool) : Bool :=
  reformTrialRelatedToSpecialCustomsArea && policyEvaluated && (freeTradeZoneDestination || otherLocalBondedZone)

theorem customsPilotPolicyReplicationBoundary :
    customsPilotPolicyReplication true true true true = true ∧ customsPilotPolicyReplication true false true true = false := by decide

example : customsPilotPolicyReplication true true true true = true := by decide
example : customsPilotPolicyReplication true false true true = false := by decide

end LocalLaw.«天津市».«本级».«中国（天津）自由贸易试验区条例».Extra3
