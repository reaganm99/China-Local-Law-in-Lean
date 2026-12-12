import Std

/- 《台州市城市轨道交通条例》
台州市人民代表大会常务委员会 · 索引公布日 2024-12-09，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
-/

namespace LocalLaw.«浙江省».«台州市».«台州市城市轨道交通条例»

/- 原文
第十一条　市发展和改革部门会同市自然资源和规划、住房和城乡建设、交通运输等有关部门和城市轨道交通建设、运营单位组织编制城市轨道交通建设规划。
城市轨道交通建设规划应当根据城市轨道交通线网规划和其他相关规划、城市发展需要和财力等情况编制，合理选择城市轨道交通系统制式、敷设方式，科学确定建设规模、项目时序、资金筹措方案。
-/

/- 建设规划编制依据。城市轨道交通建设规划应根据线网规划、其他相关规划、城市发展需要和财力等情况编制。 -/
def constructionPlanningBasis (networkPlan relatedPlans developmentNeeds
    financialCapacity : Bool) : Bool :=
  networkPlan && relatedPlans && developmentNeeds && financialCapacity

theorem constructionBasis_requiresNetworkPlan
    (relatedPlans developmentNeeds financialCapacity : Bool)
    (h : constructionPlanningBasis false relatedPlans developmentNeeds financialCapacity = true) :
    False := by
  simp [constructionPlanningBasis] at h

example : constructionPlanningBasis true true true true = true := by decide
example : constructionPlanningBasis false true true true = false := by decide
example : constructionPlanningBasis true true true false = false := by decide

/- 原文
第三十六条　因公共利益需要依法使用高架线路桥下空间的，不得影响城市轨道交通运营安全，并且应当为高架线路设施日常检查、检测和养护维修预留空间。
使用高架线路桥下空间的单位和个人，应当在桥下空间设立公示牌，公示利用面积、范围、用途、责任单位及监管部门电话，承担日常秩序管理和维护保养工作。
-/

/- 使用高架线路桥下空间的公示牌。使用单位及个人应在桥下空间设公示牌，列明利用面积、范围、用途、责任单位和监管部门电话。 -/
def underViaductNoticeComplete (posted area extent purpose responsibleUnit
    regulatorPhone : Bool) : Bool :=
  posted && area && extent && purpose && responsibleUnit && regulatorPhone

theorem underViaductNotice_requiresRegulatorPhone (phone : Bool) :
    underViaductNoticeComplete true true true true true phone = phone := by
  simp [underViaductNoticeComplete]

example : underViaductNoticeComplete true true true true true true = true := by decide
example : underViaductNoticeComplete true true true true true false = false := by decide
example : underViaductNoticeComplete false true true true true true = false := by decide

end LocalLaw.«浙江省».«台州市».«台州市城市轨道交通条例»
