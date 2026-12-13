import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第二十九条（节选）　审批办证事项所依据的法律、法规、规章修改或者废止，或者所依据的客观情况发生重大变化，为了公共利益的需要，行政机关依法变更或者撤回已经生效的审批办证事项，由此给投资者和企业造成财产损失的，行政机关应当依法给予补偿。
限定方式与履行义务
-/
def check_f9422a839238_29 : Rule :=
  ⟨"审批办证事项所依据的法律、法规、规章修改或者废止，或者所依据的客观情况发生重大变化，为了公共利益的需要，行政机关依法变更或者撤回已经生效的审批办证事项，由此给投资者和企业造成财产损失的", "行政机关", "依法", "给予补偿", .duty⟩
theorem rule_f9422a839238_29 (e : Evidence) :
    review check_f9422a839238_29 e = outcome check_f9422a839238_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9422a839238_29.context = .yes ∧ e.party check_f9422a839238_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9422a839238_29.action = .yes ∧ qualification check_f9422a839238_29 e = .yes :=
  review_iff check_f9422a839238_29 e
example : tests check_f9422a839238_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
