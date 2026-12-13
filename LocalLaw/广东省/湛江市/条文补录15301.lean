import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文节选
第二十六条（节选）　设有绿道的公园，未安装动力装置的自行车可以进入。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ef5102b19337_26 : Rule :=
  ⟨"设有绿道的公园，未安装动力装置的自行车", "本分句依上下文确定的适用主体", "", "进入", .choice⟩
theorem rule_ef5102b19337_26 (e : Evidence) :
    review check_ef5102b19337_26 e = outcome check_ef5102b19337_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef5102b19337_26.context = .yes ∧ e.party check_ef5102b19337_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef5102b19337_26.action = .yes ∧ qualification check_ef5102b19337_26 e = .yes :=
  review_iff check_ef5102b19337_26 e
example : tests check_ef5102b19337_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第九条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与其他设区的市人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8f14e4ea4198_9 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "与其他设区的市人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_8f14e4ea4198_9 (e : Evidence) :
    review check_8f14e4ea4198_9 e = outcome check_8f14e4ea4198_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f14e4ea4198_9.context = .yes ∧ e.party check_8f14e4ea4198_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f14e4ea4198_9.action = .yes ∧ qualification check_8f14e4ea4198_9 e = .yes :=
  review_iff check_8f14e4ea4198_9 e
example : tests check_8f14e4ea4198_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
