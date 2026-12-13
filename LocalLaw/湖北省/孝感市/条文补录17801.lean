import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文节选
第十四条（节选）　居住区现有停车场、停车位不能满足业主停车需求的，经业主依法共同决定，可以统筹利用业主共有场地设置、扩建停车场或者设置停车泊位，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_eda5b6702c72_14 : Rule :=
  ⟨"居住区现有停车场、停车位不能满足业主停车需求的，经业主依法共同决定，", "本分句依上下文确定的适用主体", "", "统筹利用业主共有场地设置、扩建停车场或者设置停车泊位", .choice⟩
theorem rule_eda5b6702c72_14 (e : Evidence) :
    review check_eda5b6702c72_14 e = outcome check_eda5b6702c72_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_eda5b6702c72_14.context = .yes ∧ e.party check_eda5b6702c72_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eda5b6702c72_14.action = .yes ∧ qualification check_eda5b6702c72_14 e = .yes :=
  review_iff check_eda5b6702c72_14 e
example : tests check_eda5b6702c72_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
