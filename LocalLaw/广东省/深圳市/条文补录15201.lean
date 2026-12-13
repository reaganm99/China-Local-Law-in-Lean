import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文节选
第二十九条（节选）　具体鼓励办法可以由政府有关部门或者招工、招生单位另行规定。
事项及完整规范内容核对·选择办理
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_859ead5dff3e_29 : Rule :=
  ⟨"具体鼓励办法", "具体鼓励办法", "", "由政府有关部门或者招工、招生单位另行规定", .choice⟩
theorem rule_859ead5dff3e_29 (e : Evidence) :
    review check_859ead5dff3e_29 e = outcome check_859ead5dff3e_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_859ead5dff3e_29.context = .yes ∧ e.party check_859ead5dff3e_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_859ead5dff3e_29.action = .yes ∧ qualification check_859ead5dff3e_29 e = .yes :=
  review_iff check_859ead5dff3e_29 e
example : tests check_859ead5dff3e_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
