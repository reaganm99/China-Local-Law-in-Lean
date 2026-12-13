import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文节选
第十八条（节选）　携犬人不听从劝阻或者违规进入的，管理者或者经营者可以向公安机关报告。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ed78a2cbabdc_18 : Rule :=
  ⟨"携犬人不听从劝阻或者违规进入的", "管理者或者经营者", "", "向公安机关报告", .choice⟩
theorem rule_ed78a2cbabdc_18 (e : Evidence) :
    review check_ed78a2cbabdc_18 e = outcome check_ed78a2cbabdc_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed78a2cbabdc_18.context = .yes ∧ e.party check_ed78a2cbabdc_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed78a2cbabdc_18.action = .yes ∧ qualification check_ed78a2cbabdc_18 e = .yes :=
  review_iff check_ed78a2cbabdc_18 e
example : tests check_ed78a2cbabdc_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
