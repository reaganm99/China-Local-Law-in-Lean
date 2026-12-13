import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第二十九条（节选）　交付市人民代表大会全体会议表决未获得通过的法规案，提案人可以按照本条例规定的程序重新提出，
首项明确行为的选择办理
-/
def check_a97c2fdcdf8b_29 : Rule :=
  ⟨"交付市人民代表大会全体会议表决未获得通过的法规案，提案人", "本分句依上下文确定的适用主体", "", "按照本条例规定的程序重新提出", .choice⟩
theorem rule_a97c2fdcdf8b_29 (e : Evidence) :
    review check_a97c2fdcdf8b_29 e = outcome check_a97c2fdcdf8b_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_a97c2fdcdf8b_29.context = .yes ∧ e.party check_a97c2fdcdf8b_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a97c2fdcdf8b_29.action = .yes ∧ qualification check_a97c2fdcdf8b_29 e = .yes :=
  review_iff check_a97c2fdcdf8b_29 e
example : tests check_a97c2fdcdf8b_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第四十七条（节选）　交付常务委员会全体会议表决未获得通过的法规案，提案人可以按照本条例规定的程序重新提出，
首项明确行为的选择办理
-/
def check_a97c2fdcdf8b_47 : Rule :=
  ⟨"交付常务委员会全体会议表决未获得通过的法规案，提案人", "本分句依上下文确定的适用主体", "", "按照本条例规定的程序重新提出", .choice⟩
theorem rule_a97c2fdcdf8b_47 (e : Evidence) :
    review check_a97c2fdcdf8b_47 e = outcome check_a97c2fdcdf8b_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_a97c2fdcdf8b_47.context = .yes ∧ e.party check_a97c2fdcdf8b_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a97c2fdcdf8b_47.action = .yes ∧ qualification check_a97c2fdcdf8b_47 e = .yes :=
  review_iff check_a97c2fdcdf8b_47 e
example : tests check_a97c2fdcdf8b_47 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
