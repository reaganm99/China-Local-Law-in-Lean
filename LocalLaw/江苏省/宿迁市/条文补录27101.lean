import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第二十一条（节选）　除发生危及房屋安全和人身财产安全的紧急情况，需要立即使用专项维修资金对物业进行维修、更新、改造外，换届改选小组产生至新一届业主委员会选举产生期间，业主委员会不得就选聘、解聘物业服务企业等共同管理事项，组织召开业主大会会议。
整句前提与禁止行为
-/
def check_9df7081475d8_21 : Rule :=
  ⟨"除发生危及房屋安全和人身财产安全的紧急情况，需要立即使用专项维修资金对物业进行维修、更新、改造外，换届改选小组产生至新一届业主委员会选举产生期间", "业主委员会", "", "就选聘、解聘物业服务企业等共同管理事项，组织召开业主大会会议", .ban⟩
theorem rule_9df7081475d8_21 (e : Evidence) :
    review check_9df7081475d8_21 e = outcome check_9df7081475d8_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_9df7081475d8_21.context = .yes ∧ e.party check_9df7081475d8_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9df7081475d8_21.action = .yes ∧ qualification check_9df7081475d8_21 e = .yes :=
  review_iff check_9df7081475d8_21 e
example : tests check_9df7081475d8_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
