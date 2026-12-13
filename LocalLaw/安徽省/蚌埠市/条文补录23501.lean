import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文节选
第二十九条（节选）　（二）按照技术标准分类处置生活垃圾，不得将已分类的生活垃圾混合处置；
同一事项的主体范围与禁止行为
-/
def check_d3ef94b8b963_29 : Rule :=
  ⟨"（二）按照技术标准分类处置生活垃圾", "依原条核实的行为主体或事项", "", "将已分类的生活垃圾混合处置", .ban⟩
theorem rule_d3ef94b8b963_29 (e : Evidence) :
    review check_d3ef94b8b963_29 e = outcome check_d3ef94b8b963_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_d3ef94b8b963_29.context = .yes ∧ e.party check_d3ef94b8b963_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d3ef94b8b963_29.action = .yes ∧ qualification check_d3ef94b8b963_29 e = .yes :=
  review_iff check_d3ef94b8b963_29 e
example : tests check_d3ef94b8b963_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
