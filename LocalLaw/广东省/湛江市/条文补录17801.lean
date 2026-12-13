import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第八十二条（节选）　市、县（市、区）人民代表大会专门委员会、常务委员会工作机构依法对报送备案的规范性文件进行主动审查，并可以根据需要进行专项审查。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8f14e4ea4198_82 : Rule :=
  ⟨"市、县（市、区）人民代表大会专门委员会、常务委员会工作机构依法对报送备案的规范性文件进行主动审查，并", "本分句依上下文确定的适用主体", "", "根据需要进行专项审查", .choice⟩
theorem rule_8f14e4ea4198_82 (e : Evidence) :
    review check_8f14e4ea4198_82 e = outcome check_8f14e4ea4198_82.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f14e4ea4198_82.context = .yes ∧ e.party check_8f14e4ea4198_82.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f14e4ea4198_82.action = .yes ∧ qualification check_8f14e4ea4198_82 e = .yes :=
  review_iff check_8f14e4ea4198_82 e
example : tests check_8f14e4ea4198_82 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
