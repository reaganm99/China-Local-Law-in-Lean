import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文节选
第十四条（节选）　公安机关、农业农村部门应当采取便民措施，在同一场所办理养犬登记、犬只狂犬病免疫等。
同一主体整组行为的履行义务
-/
def check_de02767fde9a_14 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关、农业农村部门", "", "采取便民措施，在同一场所办理养犬登记、犬只狂犬病免疫等", .duty⟩
theorem rule_de02767fde9a_14 (e : Evidence) :
    review check_de02767fde9a_14 e = outcome check_de02767fde9a_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_de02767fde9a_14.context = .yes ∧ e.party check_de02767fde9a_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de02767fde9a_14.action = .yes ∧ qualification check_de02767fde9a_14 e = .yes :=
  review_iff check_de02767fde9a_14 e
example : tests check_de02767fde9a_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文节选
第二十一条（节选）　养犬人按期办理犬只狂犬病免疫接种后凭免疫证明办理延续登记，符合条件的，公安机关应当予以续期。
同一主体整组行为的履行义务
-/
def check_de02767fde9a_21 : Rule :=
  ⟨"养犬人按期办理犬只狂犬病免疫接种后凭免疫证明办理延续登记，符合条件的", "公安机关", "", "予以续期", .duty⟩
theorem rule_de02767fde9a_21 (e : Evidence) :
    review check_de02767fde9a_21 e = outcome check_de02767fde9a_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_de02767fde9a_21.context = .yes ∧ e.party check_de02767fde9a_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de02767fde9a_21.action = .yes ∧ qualification check_de02767fde9a_21 e = .yes :=
  review_iff check_de02767fde9a_21 e
example : tests check_de02767fde9a_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
