import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第二十二条（节选）　小餐饮经营活动不得有本条例第十五条规定的行为。
事项及完整规范内容核对·禁止行为
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_a5651f64cedf_22 : Rule :=
  ⟨"小餐饮经营活动", "小餐饮经营活动", "", "有本条例第十五条规定的行为", .ban⟩
theorem rule_a5651f64cedf_22 (e : Evidence) :
    review check_a5651f64cedf_22 e = outcome check_a5651f64cedf_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5651f64cedf_22.context = .yes ∧ e.party check_a5651f64cedf_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5651f64cedf_22.action = .yes ∧ qualification check_a5651f64cedf_22 e = .yes :=
  review_iff check_a5651f64cedf_22 e
example : tests check_a5651f64cedf_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
