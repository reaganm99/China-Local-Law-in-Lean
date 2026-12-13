import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《珠海市律师执业保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e30c1f220c
原文节选
第二十八条（节选）　有关单位及其工作人员违反法律或者本条例规定，侵犯律师执业权利的，律师可以向律师协会或者司法行政机关反映，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_13467acd212a_28 : Rule :=
  ⟨"有关单位及其工作人员违反法律或者本条例规定，侵犯律师执业权利的，律师", "本分句依上下文确定的适用主体", "", "向律师协会或者司法行政机关反映", .choice⟩
theorem rule_13467acd212a_28 (e : Evidence) :
    review check_13467acd212a_28 e = outcome check_13467acd212a_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_13467acd212a_28.context = .yes ∧ e.party check_13467acd212a_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13467acd212a_28.action = .yes ∧ qualification check_13467acd212a_28 e = .yes :=
  review_iff check_13467acd212a_28 e
example : tests check_13467acd212a_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
