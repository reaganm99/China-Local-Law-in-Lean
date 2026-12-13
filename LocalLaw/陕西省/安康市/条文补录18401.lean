import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第十七条（节选）　养老服务设施建设应当符合相关标准规范，
首项明确行为的履行义务
-/
def check_7b9186209e1a_17 : Rule :=
  ⟨"本条适用范围与共同条件", "养老服务设施建设", "", "符合相关标准规范", .duty⟩
theorem rule_7b9186209e1a_17 (e : Evidence) :
    review check_7b9186209e1a_17 e = outcome check_7b9186209e1a_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b9186209e1a_17.context = .yes ∧ e.party check_7b9186209e1a_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b9186209e1a_17.action = .yes ∧ qualification check_7b9186209e1a_17 e = .yes :=
  review_iff check_7b9186209e1a_17 e
example : tests check_7b9186209e1a_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安康市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f
原文节选
第十六条（节选）　公民应当维护网络文明，
首项明确行为的履行义务
-/
def check_a08ed858e78d_16 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "维护网络文明", .duty⟩
theorem rule_a08ed858e78d_16 (e : Evidence) :
    review check_a08ed858e78d_16 e = outcome check_a08ed858e78d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a08ed858e78d_16.context = .yes ∧ e.party check_a08ed858e78d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a08ed858e78d_16.action = .yes ∧ qualification check_a08ed858e78d_16 e = .yes :=
  review_iff check_a08ed858e78d_16 e
example : tests check_a08ed858e78d_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
