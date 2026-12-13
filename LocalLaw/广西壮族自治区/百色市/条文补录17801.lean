import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文节选
第二十一条（节选）　住宅区没有专用停车场或者专用停车场停车位不能满足业主停车需要时，经业主依法共同决定并报住房和城乡建设部门同意后，可以在住宅区内业主共有道路或者其他共有场地施划停车位，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d8bfaac483b1_21 : Rule :=
  ⟨"住宅区没有专用停车场或者专用停车场停车位不能满足业主停车需要时，经业主依法共同决定并报住房和城乡建设部门同意后，", "本分句依上下文确定的适用主体", "", "在住宅区内业主共有道路或者其他共有场地施划停车位", .choice⟩
theorem rule_d8bfaac483b1_21 (e : Evidence) :
    review check_d8bfaac483b1_21 e = outcome check_d8bfaac483b1_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8bfaac483b1_21.context = .yes ∧ e.party check_d8bfaac483b1_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8bfaac483b1_21.action = .yes ∧ qualification check_d8bfaac483b1_21 e = .yes :=
  review_iff check_d8bfaac483b1_21 e
example : tests check_d8bfaac483b1_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第二十八条（节选）　常务委员会依照前款规定审议法规案，应当通过多种形式征求市人民代表大会代表的意见，并将有关情况予以反馈。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a34a827487c2_28 : Rule :=
  ⟨"常务委员会依照前款规定审议法规案，", "本分句依上下文确定的适用主体", "", "通过多种形式征求市人民代表大会代表的意见，并将有关情况予以反馈", .duty⟩
theorem rule_a34a827487c2_28 (e : Evidence) :
    review check_a34a827487c2_28 e = outcome check_a34a827487c2_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_a34a827487c2_28.context = .yes ∧ e.party check_a34a827487c2_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a34a827487c2_28.action = .yes ∧ qualification check_a34a827487c2_28 e = .yes :=
  review_iff check_a34a827487c2_28 e
example : tests check_a34a827487c2_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
