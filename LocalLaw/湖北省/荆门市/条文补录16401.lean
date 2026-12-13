import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第四十二条（节选）　地方性法规案经常务委员会会议第三次审议后，仍有重大问题需要进一步研究的，经主任会议同意，可以暂不付表决，交法制委员会和有关专门委员会进一步审议，并根据审议情况，决定是否提请常务委员会会议继续审议。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fcaf3647d60e_42 : Rule :=
  ⟨"地方性法规案经常务委员会会议第三次审议后，仍有重大问题需要进一步研究的，经主任会议同意，", "本分句依上下文确定的适用主体", "", "暂不付表决，交法制委员会和有关专门委员会进一步审议，并根据审议情况，决定是否提请常务委员会会议继续审议", .choice⟩
theorem rule_fcaf3647d60e_42 (e : Evidence) :
    review check_fcaf3647d60e_42 e = outcome check_fcaf3647d60e_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_fcaf3647d60e_42.context = .yes ∧ e.party check_fcaf3647d60e_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fcaf3647d60e_42.action = .yes ∧ qualification check_fcaf3647d60e_42 e = .yes :=
  review_iff check_fcaf3647d60e_42 e
example : tests check_fcaf3647d60e_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第三十七条（节选）　禁止使用摩托车、残疾人专用机动车、电动自行车、电动三轮车从事载客营运。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0369012b6af4_37 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "使用摩托车、残疾人专用机动车、电动自行车、电动三轮车从事载客营运", .ban⟩
theorem rule_0369012b6af4_37 (e : Evidence) :
    review check_0369012b6af4_37 e = outcome check_0369012b6af4_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_0369012b6af4_37.context = .yes ∧ e.party check_0369012b6af4_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0369012b6af4_37.action = .yes ∧ qualification check_0369012b6af4_37 e = .yes :=
  review_iff check_0369012b6af4_37 e
example : tests check_0369012b6af4_37 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
