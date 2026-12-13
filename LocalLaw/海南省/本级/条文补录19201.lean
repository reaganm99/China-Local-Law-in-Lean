import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第三条（节选）　具有本省户籍的公民，有依法在本省应征服兵役的义务。
明文义务的履行记录
-/
def check_01ae8465a5f7_3 : Rule :=
  ⟨"具有本省户籍的公民，", "本分句依上下文确定的适用主体", "", "依法在本省应征服兵役", .duty⟩
theorem rule_01ae8465a5f7_3 (e : Evidence) :
    review check_01ae8465a5f7_3 e = outcome check_01ae8465a5f7_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_01ae8465a5f7_3.context = .yes ∧ e.party check_01ae8465a5f7_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01ae8465a5f7_3.action = .yes ∧ qualification check_01ae8465a5f7_3 e = .yes :=
  review_iff check_01ae8465a5f7_3 e
example : tests check_01ae8465a5f7_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
