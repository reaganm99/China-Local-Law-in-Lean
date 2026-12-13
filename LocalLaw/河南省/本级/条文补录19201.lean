import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第二十三条（节选）　用电人享有持续用电、明白消费的权利，
明文权利的行使记录
-/
def check_257d9f1ff3e6_23 : Rule :=
  ⟨"用电人", "本分句依上下文确定的适用主体", "", "持续用电、明白消费", .right⟩
theorem rule_257d9f1ff3e6_23 (e : Evidence) :
    review check_257d9f1ff3e6_23 e = outcome check_257d9f1ff3e6_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_257d9f1ff3e6_23.context = .yes ∧ e.party check_257d9f1ff3e6_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_257d9f1ff3e6_23.action = .yes ∧ qualification check_257d9f1ff3e6_23 e = .yes :=
  review_iff check_257d9f1ff3e6_23 e
example : tests check_257d9f1ff3e6_23 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文节选
第二十条（节选）　在基本农田保护区从事农业生产经营的单位和个人都有保养基本农田的义务，
明文义务的履行记录
-/
def check_f35c2731f1ab_20 : Rule :=
  ⟨"本条适用范围与共同条件", "在基本农田保护区从事农业生产经营的单位和个人", "", "保养基本农田", .duty⟩
theorem rule_f35c2731f1ab_20 (e : Evidence) :
    review check_f35c2731f1ab_20 e = outcome check_f35c2731f1ab_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_f35c2731f1ab_20.context = .yes ∧ e.party check_f35c2731f1ab_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f35c2731f1ab_20.action = .yes ∧ qualification check_f35c2731f1ab_20 e = .yes :=
  review_iff check_f35c2731f1ab_20 e
example : tests check_f35c2731f1ab_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第五条（节选）　公民有保护野生动物资源的义务。
明文义务的履行记录
-/
def check_e509b97f3bfb_5 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "保护野生动物资源", .duty⟩
theorem rule_e509b97f3bfb_5 (e : Evidence) :
    review check_e509b97f3bfb_5 e = outcome check_e509b97f3bfb_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_e509b97f3bfb_5.context = .yes ∧ e.party check_e509b97f3bfb_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e509b97f3bfb_5.action = .yes ∧ qualification check_e509b97f3bfb_5 e = .yes :=
  review_iff check_e509b97f3bfb_5 e
example : tests check_e509b97f3bfb_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第二十条（节选）　老年人与配偶有相互扶养的义务。
明文义务的履行记录
-/
def check_74d5716a033c_20 : Rule :=
  ⟨"老年人与配偶", "本分句依上下文确定的适用主体", "", "相互扶养", .duty⟩
theorem rule_74d5716a033c_20 (e : Evidence) :
    review check_74d5716a033c_20 e = outcome check_74d5716a033c_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_74d5716a033c_20.context = .yes ∧ e.party check_74d5716a033c_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74d5716a033c_20.action = .yes ∧ qualification check_74d5716a033c_20 e = .yes :=
  review_iff check_74d5716a033c_20 e
example : tests check_74d5716a033c_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
