import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文节选
第二十二条（节选）　县（市、区）人民政府可以制定具体办法对传统建筑维护修缮给予财政补助、贷款贴息、奖励等。
同一主体整组行为的选择办理
-/
def check_7902e4e621f0_22 : Rule :=
  ⟨"本条适用范围与共同条件", "县（市、区）人民政府", "", "制定具体办法对传统建筑维护修缮给予财政补助、贷款贴息、奖励等", .choice⟩
theorem rule_7902e4e621f0_22 (e : Evidence) :
    review check_7902e4e621f0_22 e = outcome check_7902e4e621f0_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_7902e4e621f0_22.context = .yes ∧ e.party check_7902e4e621f0_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7902e4e621f0_22.action = .yes ∧ qualification check_7902e4e621f0_22 e = .yes :=
  review_iff check_7902e4e621f0_22 e
example : tests check_7902e4e621f0_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
