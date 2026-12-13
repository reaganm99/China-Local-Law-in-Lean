import Std

/-
《北京市大型群众性活动安全管理条例》 · 2005年9月9日通过，2010年7月30日修订，2010年12月1日起施行
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
-/

namespace LocalLaw.«北京市».«大型群众性活动安全管理»

/- 原文
第二十三条
作出安全许可决定所依据的客观情况发生重大变化的，为了公共利益的需要，作出行政许可决定的公安机关可以变更或者撤回已经生效的安全许可并及时告知承办者。由此给大型活动承办者造成财产损失的，应当依法给予补偿。
-/

-- 限于原许可机关已依本条变更或撤回生效许可后的补偿触发条件。
@[reducible]
def compensationRequired (qualifyingChangeOrWithdrawal resultingPropertyLoss : Bool) : Prop :=
  qualifyingChangeOrWithdrawal = true ∧ resultingPropertyLoss = true

theorem qualifyingLossRequiresCompensation (loss : Bool) :
    compensationRequired true loss ↔ loss = true := by
  simp [compensationRequired]

example : compensationRequired true true := by decide
example : ¬ compensationRequired true false := by decide
example : ¬ compensationRequired false true := by decide

/- 原文
第二十四条
负有大型活动安全监督管理职责的部门及其工作人员不得向承办者或者主办者提出与安全监督管理无关的要求，不得强制承办者委托指定的风险评估机构或者保安服务公司。
-/

-- 限于本条所列监督部门及其工作人员对主办者、承办者的行为。
@[reducible]
def supervisionMeetsArticle
    (unrelatedDemand forcedDesignatedRiskAssessor forcedDesignatedSecurityCompany : Bool) : Prop :=
  unrelatedDemand = false ∧ forcedDesignatedRiskAssessor = false ∧
    forcedDesignatedSecurityCompany = false

theorem unrelatedDemandViolatesArticle (riskAssessor securityCompany : Bool) :
    ¬ supervisionMeetsArticle true riskAssessor securityCompany := by
  simp [supervisionMeetsArticle]

example : supervisionMeetsArticle false false false := by decide
example : ¬ supervisionMeetsArticle false true false := by decide
example : ¬ supervisionMeetsArticle false false true := by decide

end LocalLaw.«北京市».«大型群众性活动安全管理»


/- 《北京市大型群众性活动安全管理条例》
北京市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161286ccd862b2e
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
-/

namespace LocalLaw.«北京市».«本级».«北京市大型群众性活动安全管理条例».Extra32

/- 原文
第三十二条　公安机关根据公共安全的需要，可以组织对进入大型活动场所的车辆和人员所携带物品进行安全检查。
实施安全检查的工作人员，不得从事与安全检查无关的活动，不得实施侵犯受检查人合法权益的行为。
-/

/- 检查职责及受检查人权益。公安机关因公共安全需要可组织检查，工作人员不得从事无关活动或侵害合法权益 -/
def majorEventInspectionScopeAndRights (majorPublicEvent inspectionPersonnel unrelatedActivity violatesLegalRights : Bool) : Bool :=
  majorPublicEvent && inspectionPersonnel && (unrelatedActivity || violatesLegalRights)

theorem majorEventInspectionScopeAndRightsBoundary :
    majorEventInspectionScopeAndRights true true true true = true ∧ majorEventInspectionScopeAndRights true false true true = false := by decide

example : majorEventInspectionScopeAndRights true true true true = true := by decide
example : majorEventInspectionScopeAndRights true false true true = false := by decide

end LocalLaw.«北京市».«本级».«北京市大型群众性活动安全管理条例».Extra32
