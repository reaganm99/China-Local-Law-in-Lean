import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第十九条（节选）　乡、镇人民代表大会举行会议的时候，主席、副主席和主席团其他成员，乡长、副乡长，镇长、副镇长可以向大会提出辞职，由大会决定是否接受辞职。
分句前提与独立选择许可核查
-/
def check_2cc02d9c2927_19 : Rule :=
  ⟨"乡、镇人民代表大会举行会议的时候，主席、副主席和主席团其他成员，乡长、副乡长，镇长、副镇长", "本分句依上下文确定的适用主体", "", "向大会提出辞职", .choice⟩
theorem rule_2cc02d9c2927_19 (e : Evidence) :
    review check_2cc02d9c2927_19 e = outcome check_2cc02d9c2927_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_2cc02d9c2927_19.context = .yes ∧ e.party check_2cc02d9c2927_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2cc02d9c2927_19.action = .yes ∧ qualification check_2cc02d9c2927_19 e = .yes :=
  review_iff check_2cc02d9c2927_19 e
example : tests check_2cc02d9c2927_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
