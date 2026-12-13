import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第二十九条（节选）　物业服务人应当加强日常安全巡查，
首项明确行为的履行义务
-/
def check_6bddf5aebdfd_29 : Rule :=
  ⟨"物业服务人", "本分句依上下文确定的适用主体", "", "加强日常安全巡查", .duty⟩
theorem rule_6bddf5aebdfd_29 (e : Evidence) :
    review check_6bddf5aebdfd_29 e = outcome check_6bddf5aebdfd_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bddf5aebdfd_29.context = .yes ∧ e.party check_6bddf5aebdfd_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bddf5aebdfd_29.action = .yes ∧ qualification check_6bddf5aebdfd_29 e = .yes :=
  review_iff check_6bddf5aebdfd_29 e
example : tests check_6bddf5aebdfd_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《张家口市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b6ca0a40ba3
原文节选
第十六条（节选）　承运人应当具有从事危险货物运输的资质证明，
首项明确行为的履行义务
-/
def check_cadff61806c5_16 : Rule :=
  ⟨"承运人", "本分句依上下文确定的适用主体", "", "具有从事危险货物运输的资质证明", .duty⟩
theorem rule_cadff61806c5_16 (e : Evidence) :
    review check_cadff61806c5_16 e = outcome check_cadff61806c5_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_cadff61806c5_16.context = .yes ∧ e.party check_cadff61806c5_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cadff61806c5_16.action = .yes ∧ qualification check_cadff61806c5_16 e = .yes :=
  review_iff check_cadff61806c5_16 e
example : tests check_cadff61806c5_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第五十六条（节选）　业主、物业使用人、物业服务人应当遵守有关法律法规，
首项明确行为的履行义务
-/
def check_499e39475d2a_56 : Rule :=
  ⟨"业主、物业使用人、物业服务人", "本分句依上下文确定的适用主体", "", "遵守有关法律法规", .duty⟩
theorem rule_499e39475d2a_56 (e : Evidence) :
    review check_499e39475d2a_56 e = outcome check_499e39475d2a_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_499e39475d2a_56.context = .yes ∧ e.party check_499e39475d2a_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_499e39475d2a_56.action = .yes ∧ qualification check_499e39475d2a_56 e = .yes :=
  review_iff check_499e39475d2a_56 e
example : tests check_499e39475d2a_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
