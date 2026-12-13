import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第十七条（节选）　县级以上人民政府规划、建设等部门应当在城市中心区、重要功能地段、重点景观区域组织开展城市设计，
首项明确行为的履行义务
-/
def check_61f000019b6e_17 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府规划、建设等部门", "", "在城市中心区、重要功能地段、重点景观区域组织开展城市设计", .duty⟩
theorem rule_61f000019b6e_17 (e : Evidence) :
    review check_61f000019b6e_17 e = outcome check_61f000019b6e_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_61f000019b6e_17.context = .yes ∧ e.party check_61f000019b6e_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_61f000019b6e_17.action = .yes ∧ qualification check_61f000019b6e_17 e = .yes :=
  review_iff check_61f000019b6e_17 e
example : tests check_61f000019b6e_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第二十五条（节选）　井（箱）盖、雨箅应当保持完好，
首项明确行为的履行义务
-/
def check_61f000019b6e_25 : Rule :=
  ⟨"井（箱）盖、雨箅", "本分句依上下文确定的适用主体", "", "保持完好", .duty⟩
theorem rule_61f000019b6e_25 (e : Evidence) :
    review check_61f000019b6e_25 e = outcome check_61f000019b6e_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_61f000019b6e_25.context = .yes ∧ e.party check_61f000019b6e_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_61f000019b6e_25.action = .yes ∧ qualification check_61f000019b6e_25 e = .yes :=
  review_iff check_61f000019b6e_25 e
example : tests check_61f000019b6e_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
