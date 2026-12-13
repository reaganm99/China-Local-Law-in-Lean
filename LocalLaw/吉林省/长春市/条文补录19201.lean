import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第二十八条（节选）　村民委员会或者村集体经济组织和永久基本农田保护人有开发利用永久基本农田和制止任何毁坏永久基本农田行为的权利和义务。
明文权利的行使记录
-/
def check_ed6aa9107147_28 : Rule :=
  ⟨"村民委员会或者村集体经济组织和永久基本农田保护人", "本分句依上下文确定的适用主体", "", "开发利用永久基本农田和制止任何毁坏永久基本农田行为", .right⟩
theorem rule_ed6aa9107147_28 (e : Evidence) :
    review check_ed6aa9107147_28 e = outcome check_ed6aa9107147_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed6aa9107147_28.context = .yes ∧ e.party check_ed6aa9107147_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed6aa9107147_28.action = .yes ∧ qualification check_ed6aa9107147_28 e = .yes :=
  review_iff check_ed6aa9107147_28 e
example : tests check_ed6aa9107147_28 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第十六条（节选）　老年人与配偶有相互扶养的义务。
明文义务的履行记录
-/
def check_9463d9cc8fa7_16 : Rule :=
  ⟨"老年人与配偶", "本分句依上下文确定的适用主体", "", "相互扶养", .duty⟩
theorem rule_9463d9cc8fa7_16 (e : Evidence) :
    review check_9463d9cc8fa7_16 e = outcome check_9463d9cc8fa7_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_9463d9cc8fa7_16.context = .yes ∧ e.party check_9463d9cc8fa7_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9463d9cc8fa7_16.action = .yes ∧ qualification check_9463d9cc8fa7_16 e = .yes :=
  review_iff check_9463d9cc8fa7_16 e
example : tests check_9463d9cc8fa7_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
