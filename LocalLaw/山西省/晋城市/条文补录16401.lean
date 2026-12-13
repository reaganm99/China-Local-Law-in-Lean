import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第三十九条（节选）　市、县（市、区）人民政府卫生健康部门应当支持医疗机构设立养老机构、设置老年病专科和门诊，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_63739f6a5d7f_39 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市、区）人民政府卫生健康部门", "", "支持医疗机构设立养老机构、设置老年病专科和门诊", .duty⟩
theorem rule_63739f6a5d7f_39 (e : Evidence) :
    review check_63739f6a5d7f_39 e = outcome check_63739f6a5d7f_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_63739f6a5d7f_39.context = .yes ∧ e.party check_63739f6a5d7f_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63739f6a5d7f_39.action = .yes ∧ qualification check_63739f6a5d7f_39 e = .yes :=
  review_iff check_63739f6a5d7f_39 e
example : tests check_63739f6a5d7f_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第四十八条（节选）　法规案经两次常务委员会会议审议，仍有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，可以暂不交付表决，交法制委员会进一步审议，并交有关专门委员会审议或者常务委员会有关工作机构研究。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a4984693d1e8_48 : Rule :=
  ⟨"法规案经两次常务委员会会议审议，仍有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，", "本分句依上下文确定的适用主体", "", "暂不交付表决，交法制委员会进一步审议，并交有关专门委员会审议或者常务委员会有关工作机构研究", .choice⟩
theorem rule_a4984693d1e8_48 (e : Evidence) :
    review check_a4984693d1e8_48 e = outcome check_a4984693d1e8_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_a4984693d1e8_48.context = .yes ∧ e.party check_a4984693d1e8_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a4984693d1e8_48.action = .yes ∧ qualification check_a4984693d1e8_48 e = .yes :=
  review_iff check_a4984693d1e8_48 e
example : tests check_a4984693d1e8_48 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
