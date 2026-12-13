import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第十九条（节选）　（三）发现事故隐患或者其他不安全因素，应当立即向现场管理人员或者本单位负责人报告；
同一事项的主体范围与履行义务
-/
def check_e7605cb52c4c_19 : Rule :=
  ⟨"（三）发现事故隐患或者其他不安全因素", "依原条核实的行为主体或事项", "", "立即向现场管理人员或者本单位负责人报告", .duty⟩
theorem rule_e7605cb52c4c_19 (e : Evidence) :
    review check_e7605cb52c4c_19 e = outcome check_e7605cb52c4c_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7605cb52c4c_19.context = .yes ∧ e.party check_e7605cb52c4c_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7605cb52c4c_19.action = .yes ∧ qualification check_e7605cb52c4c_19 e = .yes :=
  review_iff check_e7605cb52c4c_19 e
example : tests check_e7605cb52c4c_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
