import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第二十五条（节选）　其他地区从事规模畜禽养殖的，应当符合畜牧业发展规划、畜禽养殖污染防治规划及生态环境治理要求，并对畜禽养殖废弃物进行无害化处理。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_27ec65d568d8_25 : Rule :=
  ⟨"其他地区从事规模畜禽养殖的，", "本分句依上下文确定的适用主体", "", "符合畜牧业发展规划、畜禽养殖污染防治规划及生态环境治理要求，并对畜禽养殖废弃物进行无害化处理", .duty⟩
theorem rule_27ec65d568d8_25 (e : Evidence) :
    review check_27ec65d568d8_25 e = outcome check_27ec65d568d8_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_27ec65d568d8_25.context = .yes ∧ e.party check_27ec65d568d8_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27ec65d568d8_25.action = .yes ∧ qualification check_27ec65d568d8_25 e = .yes :=
  review_iff check_27ec65d568d8_25 e
example : tests check_27ec65d568d8_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第十六条（节选）　电力、电信、有线电视等空中架设的缆线应当规范有序。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9835f3a0e0aa_16 : Rule :=
  ⟨"电力、电信、有线电视等空中架设的缆线", "本分句依上下文确定的适用主体", "", "规范有序", .duty⟩
theorem rule_9835f3a0e0aa_16 (e : Evidence) :
    review check_9835f3a0e0aa_16 e = outcome check_9835f3a0e0aa_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_9835f3a0e0aa_16.context = .yes ∧ e.party check_9835f3a0e0aa_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9835f3a0e0aa_16.action = .yes ∧ qualification check_9835f3a0e0aa_16 e = .yes :=
  review_iff check_9835f3a0e0aa_16 e
example : tests check_9835f3a0e0aa_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
