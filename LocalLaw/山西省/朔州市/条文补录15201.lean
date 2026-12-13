import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第二十一条（节选）　国民经济和社会发展规划纲要、计划、预算的调整方案和决算草案应当在常务委员会举行全体会议审查的三十日前，交财政经济委员会进行初步审查。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_75b84e53d7f9_21 : Rule :=
  ⟨"国民经济和社会发展规划纲要、计划、预算的调整方案和决算草案", "国民经济和社会发展规划纲要、计划、预算的调整方案和决算草案", "", "在常务委员会举行全体会议审查的三十日前，交财政经济委员会进行初步审查", .duty⟩
theorem rule_75b84e53d7f9_21 (e : Evidence) :
    review check_75b84e53d7f9_21 e = outcome check_75b84e53d7f9_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_75b84e53d7f9_21.context = .yes ∧ e.party check_75b84e53d7f9_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75b84e53d7f9_21.action = .yes ∧ qualification check_75b84e53d7f9_21 e = .yes :=
  review_iff check_75b84e53d7f9_21 e
example : tests check_75b84e53d7f9_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
