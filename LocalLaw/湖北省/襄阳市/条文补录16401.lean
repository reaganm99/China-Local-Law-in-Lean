import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第三十六条（节选）　法规案经常务委员会会议第二次审议后，仍有重大问题需要进一步研究的，经主任会议同意，可以暂不付表决，交法制委员会和有关专门委员会或者常务委员会工作机构进一步审议或者研究，并根据审议或者研究情况，决定是否提请常务委员会会议第三次审议。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4fa823215d34_36 : Rule :=
  ⟨"法规案经常务委员会会议第二次审议后，仍有重大问题需要进一步研究的，经主任会议同意，", "本分句依上下文确定的适用主体", "", "暂不付表决，交法制委员会和有关专门委员会或者常务委员会工作机构进一步审议或者研究，并根据审议或者研究情况，决定是否提请常务委员会会议第三次审议", .choice⟩
theorem rule_4fa823215d34_36 (e : Evidence) :
    review check_4fa823215d34_36 e = outcome check_4fa823215d34_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fa823215d34_36.context = .yes ∧ e.party check_4fa823215d34_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fa823215d34_36.action = .yes ∧ qualification check_4fa823215d34_36 e = .yes :=
  review_iff check_4fa823215d34_36 e
example : tests check_4fa823215d34_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
