import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第八条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市、自治州的人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0ce8f41ab7e1_8 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "与有关设区的市、自治州的人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_0ce8f41ab7e1_8 (e : Evidence) :
    review check_0ce8f41ab7e1_8 e = outcome check_0ce8f41ab7e1_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ce8f41ab7e1_8.context = .yes ∧ e.party check_0ce8f41ab7e1_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ce8f41ab7e1_8.action = .yes ∧ qualification check_0ce8f41ab7e1_8 e = .yes :=
  review_iff check_0ce8f41ab7e1_8 e
example : tests check_0ce8f41ab7e1_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《内江市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940626334620d9
原文节选
第十八条（节选）　市场开办者应当在农贸市场醒目位置公布各项管理制度和管理人员名单、投诉举报电话、消费者权益争议解决途径等相关信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_28c996611771_18 : Rule :=
  ⟨"市场开办者", "本分句依上下文确定的适用主体", "", "在农贸市场醒目位置公布各项管理制度和管理人员名单、投诉举报电话、消费者权益争议解决途径等相关信息", .duty⟩
theorem rule_28c996611771_18 (e : Evidence) :
    review check_28c996611771_18 e = outcome check_28c996611771_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_28c996611771_18.context = .yes ∧ e.party check_28c996611771_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28c996611771_18.action = .yes ∧ qualification check_28c996611771_18 e = .yes :=
  review_iff check_28c996611771_18 e
example : tests check_28c996611771_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
