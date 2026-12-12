import Std

/- 《南京市社会治理促进条例》
南京市人民代表大会常务委员会 · 索引公布日 2021-02-02，施行日 2021-03-10
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db
-/

namespace LocalLaw.«江苏省».«南京市».«南京市社会治理促进条例»

/- 原文
第四十六条　镇人民政府（街道办事处）应当加强对规模较小、组织较为松散的社区服务类、文化体育类村（居）民活动团体的服务和管理，促进村（居）民情感共同体建设。
鼓励和支持社会组织在社区开展服务，支持党组织健全、公益性质明确、管理规范的社会组织参与社区公益服务，优先承接社区公共服务项目。
-/

/- 第二款社会组织优先承接社区公共服务项目。以党组织健全、公益性质明确、管理规范为触发优先支持的三个并列条件 -/
def communityServicePrioritySupport (soundPartyOrganization clearPublicBenefit
    standardizedManagement prioritySupported : Bool) : Bool :=
  !(soundPartyOrganization && clearPublicBenefit && standardizedManagement)
    || prioritySupported

theorem prioritySupportMissingWhenCriteriaMet :
    communityServicePrioritySupport true true true false = false := by decide

example : communityServicePrioritySupport true true true true = true := by decide
example : communityServicePrioritySupport true true false false = true := by decide

/- 原文
第五十一条　专职网格员是社区工作者的组成部分，在村（居）民委员会的安排下，做好网格日常走访巡查、村（居）民意见收集、协助排查处置网格内民间纠纷、排查上报网格内社会治安问题和公共安全隐患等工作。
镇人民政府（街道办事处）应当统筹协调处理网格员收集的事件信息，按照法律规定实施相对集中行政处罚权以及相关行政强制措施。对于不属于镇人民政府（街道办事处）职责范围的事项，应当统筹协调区级有关职能部门开展专项执法或者联合执法。
-/

/- 第二款职责范围外事项的协调执法。对不属于镇人民政府或街道办事处职责范围的事项，应当统筹协调区级有关职能部门开展专项执法或者联合执法 -/
def gridMatterCoordination (withinTownOrSubdistrictScope districtSpecialEnforcement
    districtJointEnforcement : Bool) : Bool :=
  withinTownOrSubdistrictScope || districtSpecialEnforcement || districtJointEnforcement

theorem outsideScopeRequiresDistrictCoordination (special joint : Bool) :
    gridMatterCoordination false special joint = true ↔
      special = true ∨ joint = true := by
  cases special <;> cases joint <;> decide

example : gridMatterCoordination false false true = true := by decide
example : gridMatterCoordination false true false = true := by decide
example : gridMatterCoordination false false false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市社会治理促进条例»
