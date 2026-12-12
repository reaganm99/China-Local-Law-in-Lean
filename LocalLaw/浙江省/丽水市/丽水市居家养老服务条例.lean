import Std

/- 《丽水市居家养老服务条例》
丽水市人民代表大会常务委员会 · 索引公布日 2022-12-01，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
-/

namespace LocalLaw.«浙江省».«丽水市».«丽水市居家养老服务条例»

/- 原文
第十条　鼓励公益慈善力量参与居家养老服务，引导各类组织和个人以投资、捐赠、捐助、志愿服务等方式参与居家养老服务工作，对有突出贡献的组织和个人，应当按照有关规定给予褒扬或者奖励。
鼓励低龄健康老年人帮扶高龄、失能、失智老年人，支持邻里互助等活动。探索山区高龄和空巢老年人关爱互助长效机制。
建立志愿服务积分激励保障机制，志愿者或者其直系亲属进入老龄后，可以将其志愿服务积分兑换相应的养老服务，具体办法由民政部门会同相关部门制定。
-/

/- 第三款积分兑换资格。进入老龄的志愿者或者其直系亲属可以按具体办法将该志愿者的积分兑换相应养老服务 -/
inductive PointsApplicant where
  | volunteer | directRelative | other
  deriving DecidableEq

def pointsExchangeEligible (applicant : PointsApplicant) (hasReachedOldAge : Bool) : Prop :=
  (applicant = .volunteer ∨ applicant = .directRelative) ∧ hasReachedOldAge = true

theorem elderlyDirectRelativeQualifies :
    pointsExchangeEligible .directRelative true :=
  ⟨Or.inr rfl, rfl⟩

example : pointsExchangeEligible .volunteer true := by
  unfold pointsExchangeEligible
  decide

example : ¬ pointsExchangeEligible .directRelative false := by
  unfold pointsExchangeEligible
  decide

example : ¬ pointsExchangeEligible .other true := by
  unfold pointsExchangeEligible
  decide

/- 原文
第十一条　民政部门组织编制养老服务设施布局专项规划，经同级自然资源和规划主管部门审查，并报本级人民政府批准后实施。
专项规划应当按照就近便利、相对集中、医养康养结合的原则，合理布局各类养老服务设施，与城镇社区建设专项规划相衔接，并纳入国土空间详细规划，构建"十五分钟"居家养老服务圈。
-/

/- 第一款专项规划实施程序。实施由民政部门组织编制的专项规划须经同级主管部门审查并经本级政府批准 -/
def planProcedureComplete (civilAffairsOrganized sameLevelReview localGovernmentApproval : Bool) : Prop :=
  civilAffairsOrganized = true ∧ sameLevelReview = true ∧ localGovernmentApproval = true

theorem implementationRequiresReview (organized reviewed : Bool)
    (h : planProcedureComplete organized reviewed true) : reviewed = true :=
  h.2.1

example : planProcedureComplete true true true := by
  unfold planProcedureComplete
  decide

example : ¬ planProcedureComplete true false true := by
  unfold planProcedureComplete
  decide

example : ¬ planProcedureComplete true true false := by
  unfold planProcedureComplete
  decide

end LocalLaw.«浙江省».«丽水市».«丽水市居家养老服务条例»
