import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第三十四条（节选）　法规案经常务委员会会议第二次审议后，仍有重大问题需要进一步研究的，经主任会议同意，可以暂不付表决，交法制委员会和有关专门委员会进一步审议，并根据审议情况，决定是否提请常务委员会会议第三次审议。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fa2edce6597d_34 : Rule :=
  ⟨"法规案经常务委员会会议第二次审议后，仍有重大问题需要进一步研究的，经主任会议同意，", "本分句依上下文确定的适用主体", "", "暂不付表决，交法制委员会和有关专门委员会进一步审议，并根据审议情况，决定是否提请常务委员会会议第三次审议", .choice⟩
theorem rule_fa2edce6597d_34 (e : Evidence) :
    review check_fa2edce6597d_34 e = outcome check_fa2edce6597d_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa2edce6597d_34.context = .yes ∧ e.party check_fa2edce6597d_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa2edce6597d_34.action = .yes ∧ qualification check_fa2edce6597d_34 e = .yes :=
  review_iff check_fa2edce6597d_34 e
example : tests check_fa2edce6597d_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《随州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea
原文节选
第二十四条（节选）　禁止电动自行车或者其蓄电池进入电梯轿厢。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fb02ac69ccf7_24 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "电动自行车或者其蓄电池进入电梯轿厢", .ban⟩
theorem rule_fb02ac69ccf7_24 (e : Evidence) :
    review check_fb02ac69ccf7_24 e = outcome check_fb02ac69ccf7_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_fb02ac69ccf7_24.context = .yes ∧ e.party check_fb02ac69ccf7_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fb02ac69ccf7_24.action = .yes ∧ qualification check_fb02ac69ccf7_24 e = .yes :=
  review_iff check_fb02ac69ccf7_24 e
example : tests check_fb02ac69ccf7_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
