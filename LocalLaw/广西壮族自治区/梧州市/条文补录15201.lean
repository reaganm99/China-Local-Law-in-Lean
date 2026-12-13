import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第四十二条（节选）　拟提请常务委员会会议审议通过的法规案，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估，评估情况由法制委员会在审议结果报告中予以说明。
事项及完整规范内容核对·选择办理
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_611093d40eb6_42 : Rule :=
  ⟨"拟提请常务委员会会议审议通过的法规案", "常务委员会法制工作机构", "", "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估，评估情况由法制委员会在审议结果报告中予以说明", .choice⟩
theorem rule_611093d40eb6_42 (e : Evidence) :
    review check_611093d40eb6_42 e = outcome check_611093d40eb6_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_611093d40eb6_42.context = .yes ∧ e.party check_611093d40eb6_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_611093d40eb6_42.action = .yes ∧ qualification check_611093d40eb6_42 e = .yes :=
  review_iff check_611093d40eb6_42 e
example : tests check_611093d40eb6_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
