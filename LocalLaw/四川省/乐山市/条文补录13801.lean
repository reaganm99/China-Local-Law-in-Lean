import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《乐山市三江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eafcd88458e
原文节选
第十三条（节选）　市、县级人民政府及其有关部门应当加强对燃煤、工业、机动车船、扬尘、农业等大气污染的综合防治工作，控制或者逐步削减大气污染物的排放量，使大气环境质量达到规定标准并逐步改善。
适用语境与履行义务
-/
def check_c5a493458b75_13 : Rule :=
  ⟨"市、县级人民政府及其有关部门", "市、县级人民政府及其有关部门", "", "加强对燃煤、工业、机动车船、扬尘、农业等大气污染的综合防治工作，控制或者逐步削减大气污染物的排放量，使大气环境质量达到规定标准并逐步改善", .duty⟩
theorem rule_c5a493458b75_13 (e : Evidence) :
    review check_c5a493458b75_13 e = outcome check_c5a493458b75_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_c5a493458b75_13.context = .yes ∧ e.party check_c5a493458b75_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c5a493458b75_13.action = .yes ∧ qualification check_c5a493458b75_13 e = .yes :=
  review_iff check_c5a493458b75_13 e
example : tests check_c5a493458b75_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
