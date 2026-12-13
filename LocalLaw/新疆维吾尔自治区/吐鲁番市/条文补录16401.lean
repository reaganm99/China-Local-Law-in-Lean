import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第三十七条（节选）　常务委员会会议审议地方性法规案时，如果提出专业性问题需要进一步研究的，由主任会议提出，经联组会议或者全体会议同意，可以暂不交付表决，交法制委员会进一步审议，并交有关的专门委员会审议或者常务委员会有关工作机构研究，提出审议意见报告，并印发常务委员会会议和法制委员会。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6a70113aa015_37 : Rule :=
  ⟨"常务委员会会议审议地方性法规案时，如果提出专业性问题需要进一步研究的，由主任会议提出，经联组会议或者全体会议同意，", "本分句依上下文确定的适用主体", "", "暂不交付表决，交法制委员会进一步审议，并交有关的专门委员会审议或者常务委员会有关工作机构研究，提出审议意见报告，并印发常务委员会会议和法制委员会", .choice⟩
theorem rule_6a70113aa015_37 (e : Evidence) :
    review check_6a70113aa015_37 e = outcome check_6a70113aa015_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a70113aa015_37.context = .yes ∧ e.party check_6a70113aa015_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a70113aa015_37.action = .yes ∧ qualification check_6a70113aa015_37 e = .yes :=
  review_iff check_6a70113aa015_37 e
example : tests check_6a70113aa015_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
