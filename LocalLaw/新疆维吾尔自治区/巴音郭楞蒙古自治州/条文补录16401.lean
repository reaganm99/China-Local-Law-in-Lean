import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第四十八条（节选）　法规案经常务委员会会议第二次审议后，仍有重大问题需要进一步研究的，经主任会议同意，可以暂不付表决，交法制委员会和有关的专门委员会进一步审议，并根据审议情况，决定是否提请常务委员会会议第三次审议。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_995ca5643240_48 : Rule :=
  ⟨"法规案经常务委员会会议第二次审议后，仍有重大问题需要进一步研究的，经主任会议同意，", "本分句依上下文确定的适用主体", "", "暂不付表决，交法制委员会和有关的专门委员会进一步审议，并根据审议情况，决定是否提请常务委员会会议第三次审议", .choice⟩
theorem rule_995ca5643240_48 (e : Evidence) :
    review check_995ca5643240_48 e = outcome check_995ca5643240_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_995ca5643240_48.context = .yes ∧ e.party check_995ca5643240_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_995ca5643240_48.action = .yes ∧ qualification check_995ca5643240_48 e = .yes :=
  review_iff check_995ca5643240_48 e
example : tests check_995ca5643240_48 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第二十五条（节选）　燃气用户不按照规定进行整改可能造成安全事故的，燃气经营者应当按合同约定停止供气，并在隐患消除后二十四小时内恢复供气。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c0fb7ef6d5ce_25 : Rule :=
  ⟨"燃气用户不按照规定进行整改可能造成安全事故的", "燃气经营者", "", "按合同约定停止供气，并在隐患消除后二十四小时内恢复供气", .duty⟩
theorem rule_c0fb7ef6d5ce_25 (e : Evidence) :
    review check_c0fb7ef6d5ce_25 e = outcome check_c0fb7ef6d5ce_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0fb7ef6d5ce_25.context = .yes ∧ e.party check_c0fb7ef6d5ce_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0fb7ef6d5ce_25.action = .yes ∧ qualification check_c0fb7ef6d5ce_25 e = .yes :=
  review_iff check_c0fb7ef6d5ce_25 e
example : tests check_c0fb7ef6d5ce_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
