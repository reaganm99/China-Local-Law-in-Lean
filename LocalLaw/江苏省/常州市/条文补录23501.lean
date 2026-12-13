import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第二十六条（节选）　（四）收集作业后应当将收集容器复位，及时清理收集、运输作业过程中产生的废水、废渣，保持场地环境整洁；
同一事项的主体范围与履行义务
-/
def check_677d81819e91_26 : Rule :=
  ⟨"（四）收集作业后", "依原条核实的行为主体或事项", "", "将收集容器复位，及时清理收集、运输作业过程中产生的废水、废渣，保持场地环境整洁", .duty⟩
theorem rule_677d81819e91_26 (e : Evidence) :
    review check_677d81819e91_26 e = outcome check_677d81819e91_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_677d81819e91_26.context = .yes ∧ e.party check_677d81819e91_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_677d81819e91_26.action = .yes ∧ qualification check_677d81819e91_26 e = .yes :=
  review_iff check_677d81819e91_26 e
example : tests check_677d81819e91_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
