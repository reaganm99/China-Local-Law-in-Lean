import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第三十一条（节选）　盲人、智力残疾人、双下肢残疾人和其他重度残疾人进入前款规定的公共场所，可以允许一名陪护人员享受免费或者减半缴费优惠。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ad368ed28607_31 : Rule :=
  ⟨"盲人、智力残疾人、双下肢残疾人和其他重度残疾人进入前款规定的公共场所，", "本分句依上下文确定的适用主体", "", "允许一名陪护人员享受免费或者减半缴费优惠", .choice⟩
theorem rule_ad368ed28607_31 (e : Evidence) :
    review check_ad368ed28607_31 e = outcome check_ad368ed28607_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad368ed28607_31.context = .yes ∧ e.party check_ad368ed28607_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad368ed28607_31.action = .yes ∧ qualification check_ad368ed28607_31 e = .yes :=
  review_iff check_ad368ed28607_31 e
example : tests check_ad368ed28607_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
