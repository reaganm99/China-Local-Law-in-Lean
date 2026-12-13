import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《十堰市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
原文节选
第二十九条（节选）　禁止在山体修复治理过程中，对修复治理区域周边的生态环境造成新的破坏。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7adbee12c46d_29 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在山体修复治理过程中，对修复治理区域周边的生态环境造成新的破坏", .ban⟩
theorem rule_7adbee12c46d_29 (e : Evidence) :
    review check_7adbee12c46d_29 e = outcome check_7adbee12c46d_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_7adbee12c46d_29.context = .yes ∧ e.party check_7adbee12c46d_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7adbee12c46d_29.action = .yes ∧ qualification check_7adbee12c46d_29 e = .yes :=
  review_iff check_7adbee12c46d_29 e
example : tests check_7adbee12c46d_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第三十六条（节选）　法规案经常务委员会会议第二次审议后，仍有重大问题需要进一步研究的，经主任会议同意，可以暂不付表决，交法制委员会和有关专门委员会进一步审议，并根据审议情况，决定是否提请常务委员会会议第三次审议。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e85621a53e60_36 : Rule :=
  ⟨"法规案经常务委员会会议第二次审议后，仍有重大问题需要进一步研究的，经主任会议同意，", "本分句依上下文确定的适用主体", "", "暂不付表决，交法制委员会和有关专门委员会进一步审议，并根据审议情况，决定是否提请常务委员会会议第三次审议", .choice⟩
theorem rule_e85621a53e60_36 (e : Evidence) :
    review check_e85621a53e60_36 e = outcome check_e85621a53e60_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_e85621a53e60_36.context = .yes ∧ e.party check_e85621a53e60_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e85621a53e60_36.action = .yes ∧ qualification check_e85621a53e60_36 e = .yes :=
  review_iff check_e85621a53e60_36 e
example : tests check_e85621a53e60_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第十五条（节选）　加强野生动物及其栖息地保护，革除乱捕、滥食野生动物陋习，培育文明健康的饮食风尚，禁止非法食用、买卖野生动物及其制品。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5a029a726531_15 : Rule :=
  ⟨"加强野生动物及其栖息地保护，革除乱捕、滥食野生动物陋习，培育文明健康的饮食风尚，", "本分句依上下文确定的适用主体", "", "非法食用、买卖野生动物及其制品", .ban⟩
theorem rule_5a029a726531_15 (e : Evidence) :
    review check_5a029a726531_15 e = outcome check_5a029a726531_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a029a726531_15.context = .yes ∧ e.party check_5a029a726531_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a029a726531_15.action = .yes ∧ qualification check_5a029a726531_15 e = .yes :=
  review_iff check_5a029a726531_15 e
example : tests check_5a029a726531_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
