import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文节选
第二十七条（节选）　历史建筑应当整体保护其建筑元素、历史信息和附属的建筑物、构筑物、古树名木、园林景观、设施设备等，重点保护体现历史文化、建筑艺术、科学技术等核心价值的外观、结构、构件和历史环境要素等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_341b2698eb44_27 : Rule :=
  ⟨"历史建筑", "本分句依上下文确定的适用主体", "", "整体保护其建筑元素、历史信息和附属的建筑物、构筑物、古树名木、园林景观、设施设备等，重点保护体现历史文化、建筑艺术、科学技术等核心价值的外观、结构、构件和历史环境要素等", .duty⟩
theorem rule_341b2698eb44_27 (e : Evidence) :
    review check_341b2698eb44_27 e = outcome check_341b2698eb44_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_341b2698eb44_27.context = .yes ∧ e.party check_341b2698eb44_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_341b2698eb44_27.action = .yes ∧ qualification check_341b2698eb44_27 e = .yes :=
  review_iff check_341b2698eb44_27 e
example : tests check_341b2698eb44_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第二十二条（节选）　常务委员会依照前款规定审议法规案，应当通过多种形式征求市人民代表大会代表的意见，并将有关情况予以反馈。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1cf7b48db569_22 : Rule :=
  ⟨"常务委员会依照前款规定审议法规案，", "本分句依上下文确定的适用主体", "", "通过多种形式征求市人民代表大会代表的意见，并将有关情况予以反馈", .duty⟩
theorem rule_1cf7b48db569_22 (e : Evidence) :
    review check_1cf7b48db569_22 e = outcome check_1cf7b48db569_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_1cf7b48db569_22.context = .yes ∧ e.party check_1cf7b48db569_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1cf7b48db569_22.action = .yes ∧ qualification check_1cf7b48db569_22 e = .yes :=
  review_iff check_1cf7b48db569_22 e
example : tests check_1cf7b48db569_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
