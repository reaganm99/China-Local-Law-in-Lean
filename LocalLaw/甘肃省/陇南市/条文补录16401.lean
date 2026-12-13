import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第四十三条（节选）　法规案经常务委员会三次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，可以暂不交付表决，交法制委员会进一步审议。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_344d81a25f43_43 : Rule :=
  ⟨"法规案经常务委员会三次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，", "本分句依上下文确定的适用主体", "", "暂不交付表决，交法制委员会进一步审议", .choice⟩
theorem rule_344d81a25f43_43 (e : Evidence) :
    review check_344d81a25f43_43 e = outcome check_344d81a25f43_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_344d81a25f43_43.context = .yes ∧ e.party check_344d81a25f43_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_344d81a25f43_43.action = .yes ∧ qualification check_344d81a25f43_43 e = .yes :=
  review_iff check_344d81a25f43_43 e
example : tests check_344d81a25f43_43 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第四十五条（节选）　必要时，主任会议也可以决定延期审议。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_344d81a25f43_45 : Rule :=
  ⟨"必要时，主任会议也", "本分句依上下文确定的适用主体", "", "决定延期审议", .choice⟩
theorem rule_344d81a25f43_45 (e : Evidence) :
    review check_344d81a25f43_45 e = outcome check_344d81a25f43_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_344d81a25f43_45.context = .yes ∧ e.party check_344d81a25f43_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_344d81a25f43_45.action = .yes ∧ qualification check_344d81a25f43_45 e = .yes :=
  review_iff check_344d81a25f43_45 e
example : tests check_344d81a25f43_45 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
