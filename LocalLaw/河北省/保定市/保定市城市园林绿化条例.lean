import Std

/- 《保定市城市园林绿化条例》
保定市人民代表大会常务委员会 · 索引公布日 2022-04-08，施行日 2022-06-01
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
-/

namespace LocalLaw.«河北省».«保定市».«保定市城市园林绿化条例»

/- 原文
第十四条　下列区域城市绿线的调整，不得减少绿线范围内的绿地面积：
（一）综合公园、专类公园等公园绿地；
（二）重要的防护绿地；
（三）城市风貌保护区、饮用水源地保护区、湿地以及其他对本市生态环境保护有重要意义的绿地；
（四）法律法规规定的其他区域。
-/

/- 列举区域的绿线调整面积限制。公园绿地等列举区域调整绿线时，调整后绿地面积不得小于调整前面积 -/
def greenLineAreaRestriction (listedArea : Bool) (before after : Nat) : Prop :=
  listedArea = true → before ≤ after

theorem equalAreaSatisfiesRestriction (before : Nat) :
    greenLineAreaRestriction true before before := by
  intro _
  exact Nat.le_refl before

example : greenLineAreaRestriction true 10 12 := by
  intro _
  decide

example : ¬ greenLineAreaRestriction true 10 9 := by
  intro restricted
  exact (by decide : ¬ (10 ≤ 9)) (restricted rfl)

/- 原文
第十五条　下列事项在报请批准前，应当经市、县（市）国土空间规划委员会审议：
（一）编制或者修改城市绿地系统规划；
（二）划定或者调整城市绿线；
（三）改变城市绿地性质；
（四）绿地面积达不到规定标准而确需建设的建设项目；
（五）重要的城市园林绿化工程设计方案；
（六）涉及城市园林绿化的其他重大事项。
对前款规定的事项，有关机关在依法作出审批或者批准决定前，应当按照规定组织专家论证并向社会公示，听取公众意见。
-/

/- 所列事项的报批及审批程序。报请批准前须经规划委员会审议，决定前须组织专家论证并公示听取公众意见 -/
def greenPlanningApprovalProcedure
    (committeeBeforeSubmission expertsBeforeDecision publishedBeforeDecision
      heardPublicBeforeDecision : Bool) : Bool :=
  committeeBeforeSubmission && expertsBeforeDecision && publishedBeforeDecision &&
    heardPublicBeforeDecision

theorem missingCommitteeReviewFails :
    greenPlanningApprovalProcedure false true true true = false := by decide

example : greenPlanningApprovalProcedure true true true true = true := by decide
example : greenPlanningApprovalProcedure true true false true = false := by decide

end LocalLaw.«河北省».«保定市».«保定市城市园林绿化条例»
