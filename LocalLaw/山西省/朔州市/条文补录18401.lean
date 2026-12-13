import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第十一条（节选）　物业管理用房的坐落和面积应当在建设工程规划许可证及附件附图中载明，
首项明确行为的履行义务
-/
def check_038f39fadb8d_11 : Rule :=
  ⟨"物业管理用房的坐落和面积", "本分句依上下文确定的适用主体", "", "在建设工程规划许可证及附件附图中载明", .duty⟩
theorem rule_038f39fadb8d_11 (e : Evidence) :
    review check_038f39fadb8d_11 e = outcome check_038f39fadb8d_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_038f39fadb8d_11.context = .yes ∧ e.party check_038f39fadb8d_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_038f39fadb8d_11.action = .yes ∧ qualification check_038f39fadb8d_11 e = .yes :=
  review_iff check_038f39fadb8d_11 e
example : tests check_038f39fadb8d_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
