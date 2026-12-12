import Std

/- 《宁夏回族自治区非物质文化遗产保护条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2021-07-30，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区非物质文化遗产保护条例»

/- 原文
第二十一条　县级以上人民政府文化和旅游主管部门应当将拟列入非物质文化遗产代表性项目名录的项目向社会公示，征求公众意见。公示时间不得少于二十日。
-/

/- 拟列入代表性项目名录的项目公示。项目须向社会公示、征求公众意见，且公示至少二十日。 -/
def heritageNoticeCompliant (published solicitsFeedback : Bool) (days : Nat) : Prop :=
  published = true ∧ solicitsFeedback = true ∧ 20 ≤ days

theorem shortNoticeFails (published solicitsFeedback : Bool) (days : Nat)
    (h : days < 20) : ¬ heritageNoticeCompliant published solicitsFeedback days :=
  fun compliant => (Nat.not_le_of_gt h) compliant.2.2

example : heritageNoticeCompliant true true 20 := by
  unfold heritageNoticeCompliant
  decide

example : ¬ heritageNoticeCompliant true true 19 := by
  unfold heritageNoticeCompliant
  decide

/- 原文
第二十七条　县级以上人民政府文化和旅游主管部门可以认定非物质文化遗产代表性项目保护单位，并通过补助、奖励等方式支持其开展相关保护工作。
代表性项目保护单位应当具备下列条件：
（一）有该项目代表性传承人或者相对完整的资料、实物；
（二）具备制定和实施该项目保护计划的能力；
（三）具备开展传承、展示活动的场所和条件。
-/

/- 代表性项目保护单位条件。须具备代表性传承人或相对完整的资料和实物，具备制定和实施保护计划的能力，并具备传承、展示活动的场所和条件。 -/
def protectionUnitQualified
    (inheritor completeHoldings canPlanAndImplement venueAndConditions : Bool) : Prop :=
  (inheritor = true ∨ completeHoldings = true) ∧
    canPlanAndImplement = true ∧ venueAndConditions = true

theorem protectionUnitHasInheritorOrHoldings
    (inheritor completeHoldings canPlanAndImplement venueAndConditions : Bool)
    (h : protectionUnitQualified inheritor completeHoldings canPlanAndImplement venueAndConditions) :
    inheritor = true ∨ completeHoldings = true :=
  h.1

example : protectionUnitQualified false true true true := by
  unfold protectionUnitQualified
  decide

example : ¬ protectionUnitQualified true false true false := by
  unfold protectionUnitQualified
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区非物质文化遗产保护条例»
