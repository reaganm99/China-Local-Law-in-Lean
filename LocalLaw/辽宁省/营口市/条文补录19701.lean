import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第四十二条（节选）　市、县（市）区人民政府应当以基层医疗卫生服务机构为依托，整合各类医疗卫生和社会资源，为老年人提供基本医疗和护理服务，有条件的可以设置安宁疗护床位。
分句前提与独立义务核查
-/
def check_55da72512b7b_42 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市）区人民政府", "", "以基层医疗卫生服务机构为依托", .duty⟩
theorem rule_55da72512b7b_42 (e : Evidence) :
    review check_55da72512b7b_42 e = outcome check_55da72512b7b_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_55da72512b7b_42.context = .yes ∧ e.party check_55da72512b7b_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_55da72512b7b_42.action = .yes ∧ qualification check_55da72512b7b_42 e = .yes :=
  review_iff check_55da72512b7b_42 e
example : tests check_55da72512b7b_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
