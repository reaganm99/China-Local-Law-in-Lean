import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第十四条（节选）　（二）尊重他人权益，不得侵害他人名誉、隐私、知识产权和其他合法权益；
同一事项的主体范围与禁止行为
-/
def check_e77ecc27275b_14 : Rule :=
  ⟨"（二）尊重他人权益", "依原条核实的行为主体或事项", "", "侵害他人名誉、隐私、知识产权和其他合法权益", .ban⟩
theorem rule_e77ecc27275b_14 (e : Evidence) :
    review check_e77ecc27275b_14 e = outcome check_e77ecc27275b_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_e77ecc27275b_14.context = .yes ∧ e.party check_e77ecc27275b_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e77ecc27275b_14.action = .yes ∧ qualification check_e77ecc27275b_14 e = .yes :=
  review_iff check_e77ecc27275b_14 e
example : tests check_e77ecc27275b_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
