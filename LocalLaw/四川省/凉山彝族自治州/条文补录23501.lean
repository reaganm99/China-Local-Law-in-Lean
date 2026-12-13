import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第八条（节选）　（四）开展野外露营、垂钓等户外活动，应当严格遵守森林草原防灭火、生态环境保护等有关规定；
同一事项的主体范围与履行义务
-/
def check_73fb3fb68f61_8 : Rule :=
  ⟨"（四）开展野外露营、垂钓等户外活动", "依原条核实的行为主体或事项", "严格", "遵守森林草原防灭火、生态环境保护等有关规定", .duty⟩
theorem rule_73fb3fb68f61_8 (e : Evidence) :
    review check_73fb3fb68f61_8 e = outcome check_73fb3fb68f61_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_73fb3fb68f61_8.context = .yes ∧ e.party check_73fb3fb68f61_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73fb3fb68f61_8.action = .yes ∧ qualification check_73fb3fb68f61_8 e = .yes :=
  review_iff check_73fb3fb68f61_8 e
example : tests check_73fb3fb68f61_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第十五条（节选）　（四）不在禁养区内饲养犬只，不在限养区内饲养烈性犬和大型犬，不得遗弃饲养犬只；
同一事项的主体范围与禁止行为
-/
def check_73fb3fb68f61_15 : Rule :=
  ⟨"（四）不在禁养区内饲养犬只，不在限养区内饲养烈性犬和大型犬", "依原条核实的行为主体或事项", "", "遗弃饲养犬只", .ban⟩
theorem rule_73fb3fb68f61_15 (e : Evidence) :
    review check_73fb3fb68f61_15 e = outcome check_73fb3fb68f61_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_73fb3fb68f61_15.context = .yes ∧ e.party check_73fb3fb68f61_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73fb3fb68f61_15.action = .yes ∧ qualification check_73fb3fb68f61_15 e = .yes :=
  review_iff check_73fb3fb68f61_15 e
example : tests check_73fb3fb68f61_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
