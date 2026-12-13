import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《拉萨市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a967b3d1717
原文节选
第十六条（节选）　市、县（区）人民政府应当编制火灾应急预案，
首项明确行为的履行义务
-/
def check_3a6084630615_16 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（区）人民政府", "", "编制火灾应急预案", .duty⟩
theorem rule_3a6084630615_16 (e : Evidence) :
    review check_3a6084630615_16 e = outcome check_3a6084630615_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a6084630615_16.context = .yes ∧ e.party check_3a6084630615_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a6084630615_16.action = .yes ∧ qualification check_3a6084630615_16 e = .yes :=
  review_iff check_3a6084630615_16 e
example : tests check_3a6084630615_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《拉萨市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bed196a812ba
原文节选
第二十七条（节选）　病媒生物防控应当采用科学方法，
首项明确行为的履行义务
-/
def check_89b5bd1e1f8d_27 : Rule :=
  ⟨"病媒生物防控", "本分句依上下文确定的适用主体", "", "采用科学方法", .duty⟩
theorem rule_89b5bd1e1f8d_27 (e : Evidence) :
    review check_89b5bd1e1f8d_27 e = outcome check_89b5bd1e1f8d_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_89b5bd1e1f8d_27.context = .yes ∧ e.party check_89b5bd1e1f8d_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89b5bd1e1f8d_27.action = .yes ∧ qualification check_89b5bd1e1f8d_27 e = .yes :=
  review_iff check_89b5bd1e1f8d_27 e
example : tests check_89b5bd1e1f8d_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
