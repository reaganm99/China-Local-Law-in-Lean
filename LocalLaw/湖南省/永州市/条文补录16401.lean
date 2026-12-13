import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《永州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181907350630190821d70ec401d
原文节选
第十条（节选）　摩崖石刻保护范围内和建设控制地带内，与文物保护有关的行政处罚，可以委托摩崖石刻所在地乡（镇）人民政府、街道办事处实施。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3ba2dc92127c_10 : Rule :=
  ⟨"摩崖石刻保护范围内和建设控制地带内，与文物保护有关的行政处罚，", "本分句依上下文确定的适用主体", "", "委托摩崖石刻所在地乡（镇）人民政府、街道办事处实施", .choice⟩
theorem rule_3ba2dc92127c_10 (e : Evidence) :
    review check_3ba2dc92127c_10 e = outcome check_3ba2dc92127c_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ba2dc92127c_10.context = .yes ∧ e.party check_3ba2dc92127c_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ba2dc92127c_10.action = .yes ∧ qualification check_3ba2dc92127c_10 e = .yes :=
  review_iff check_3ba2dc92127c_10 e
example : tests check_3ba2dc92127c_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
