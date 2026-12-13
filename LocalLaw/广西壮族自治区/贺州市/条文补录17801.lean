import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第三十条（节选）　居住区停车场或者停车泊位不能满足停车需要的，经业主依法共同决定，可以在居住区内共有空置场地、道路划定业主停车位，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ba7e7447f6be_30 : Rule :=
  ⟨"居住区停车场或者停车泊位不能满足停车需要的，经业主依法共同决定，", "本分句依上下文确定的适用主体", "", "在居住区内共有空置场地、道路划定业主停车位", .choice⟩
theorem rule_ba7e7447f6be_30 (e : Evidence) :
    review check_ba7e7447f6be_30 e = outcome check_ba7e7447f6be_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba7e7447f6be_30.context = .yes ∧ e.party check_ba7e7447f6be_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba7e7447f6be_30.action = .yes ∧ qualification check_ba7e7447f6be_30 e = .yes :=
  review_iff check_ba7e7447f6be_30 e
example : tests check_ba7e7447f6be_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
