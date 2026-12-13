import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《中山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
原文节选
第七条（节选）　市、镇人民政府、街道办事处可以聘请人大代表、政协委员、民主党派成员、无党派人士、专家学者、行业协会商会负责人、企业代表、执业律师、媒体记者和群众代表等担任社会监督员，对营商环境问题进行监督。
适用语境与选择办理
-/
def check_29b4573f3cc0_7 : Rule :=
  ⟨"市、镇人民政府、街道办事处", "市、镇人民政府、街道办事处", "", "聘请人大代表、政协委员、民主党派成员、无党派人士、专家学者、行业协会商会负责人、企业代表、执业律师、媒体记者和群众代表等担任社会监督员，对营商环境问题进行监督", .choice⟩
theorem rule_29b4573f3cc0_7 (e : Evidence) :
    review check_29b4573f3cc0_7 e = outcome check_29b4573f3cc0_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_29b4573f3cc0_7.context = .yes ∧ e.party check_29b4573f3cc0_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_29b4573f3cc0_7.action = .yes ∧ qualification check_29b4573f3cc0_7 e = .yes :=
  review_iff check_29b4573f3cc0_7 e
example : tests check_29b4573f3cc0_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
