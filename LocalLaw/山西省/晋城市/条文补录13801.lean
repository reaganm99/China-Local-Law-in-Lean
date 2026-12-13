import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第十条（节选）　编制公共交通规划应当公开征求社会公众意见，并注重征求公共交通经营企业的意见。
适用语境与履行义务
-/
def check_efc1c5e5ae5d_10 : Rule :=
  ⟨"编制公共交通规划", "编制公共交通规划", "", "公开征求社会公众意见，并注重征求公共交通经营企业的意见", .duty⟩
theorem rule_efc1c5e5ae5d_10 (e : Evidence) :
    review check_efc1c5e5ae5d_10 e = outcome check_efc1c5e5ae5d_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_efc1c5e5ae5d_10.context = .yes ∧ e.party check_efc1c5e5ae5d_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_efc1c5e5ae5d_10.action = .yes ∧ qualification check_efc1c5e5ae5d_10 e = .yes :=
  review_iff check_efc1c5e5ae5d_10 e
example : tests check_efc1c5e5ae5d_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
