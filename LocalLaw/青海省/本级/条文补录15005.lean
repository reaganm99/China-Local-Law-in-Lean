import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文节选
第十三条（节选）　水工程建设必须符合流域综合规划。
适用语境与履行义务
-/
def check_df3cae04d503_13 : Rule :=
  ⟨"水工程建设", "水工程建设", "", "符合流域综合规划", .duty⟩
theorem rule_df3cae04d503_13 (e : Evidence) :
    review check_df3cae04d503_13 e = outcome check_df3cae04d503_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_df3cae04d503_13.context = .yes ∧ e.party check_df3cae04d503_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_df3cae04d503_13.action = .yes ∧ qualification check_df3cae04d503_13 e = .yes :=
  review_iff check_df3cae04d503_13 e
example : tests check_df3cae04d503_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
