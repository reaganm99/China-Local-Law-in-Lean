import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《福州市科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805353646d8
原文节选
第十六条（节选）　企业用于研究开发新技术、新产品、新工艺发生的费用按税法规定可以在计算应纳税所得额时予以加计扣除。
事项及完整规范内容核对·选择办理
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_22c06a0b0122_16 : Rule :=
  ⟨"企业用于研究开发新技术、新产品、新工艺发生的费用按税法规定", "企业用于研究开发新技术、新产品、新工艺发生的费用按税法规定", "", "在计算应纳税所得额时予以加计扣除", .choice⟩
theorem rule_22c06a0b0122_16 (e : Evidence) :
    review check_22c06a0b0122_16 e = outcome check_22c06a0b0122_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_22c06a0b0122_16.context = .yes ∧ e.party check_22c06a0b0122_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22c06a0b0122_16.action = .yes ∧ qualification check_22c06a0b0122_16 e = .yes :=
  review_iff check_22c06a0b0122_16 e
example : tests check_22c06a0b0122_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
