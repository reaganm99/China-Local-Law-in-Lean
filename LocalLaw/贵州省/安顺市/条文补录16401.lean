import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文节选
第十八条（节选）　人均土地少、不能保障一户一宅的村寨，乡级以上人民政府在充分尊重农村村民意愿的基础上，可以通过连片整治宅基地等方式，集中建设农村公寓、住宅小区以保障农村村民住房需求。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e20c5a812fd7_18 : Rule :=
  ⟨"人均土地少、不能保障一户一宅的村寨，乡级以上人民政府在充分尊重农村村民意愿的基础上，", "本分句依上下文确定的适用主体", "", "通过连片整治宅基地等方式，集中建设农村公寓、住宅小区以保障农村村民住房需求", .choice⟩
theorem rule_e20c5a812fd7_18 (e : Evidence) :
    review check_e20c5a812fd7_18 e = outcome check_e20c5a812fd7_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_e20c5a812fd7_18.context = .yes ∧ e.party check_e20c5a812fd7_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e20c5a812fd7_18.action = .yes ∧ qualification check_e20c5a812fd7_18 e = .yes :=
  review_iff check_e20c5a812fd7_18 e
example : tests check_e20c5a812fd7_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
