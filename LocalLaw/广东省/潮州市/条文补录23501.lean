import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第十七条（节选）　（四）不侵犯他人的个人隐私，未经授权同意，不得公开他人肖像、身份、收入、家庭成员及住址等个人信息；
同一事项的主体范围与禁止行为
-/
def check_16a035487d98_17 : Rule :=
  ⟨"（四）不侵犯他人的个人隐私，未经授权同意", "依原条核实的行为主体或事项", "公开", "他人肖像、身份、收入、家庭成员及住址等个人信息", .ban⟩
theorem rule_16a035487d98_17 (e : Evidence) :
    review check_16a035487d98_17 e = outcome check_16a035487d98_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_16a035487d98_17.context = .yes ∧ e.party check_16a035487d98_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16a035487d98_17.action = .yes ∧ qualification check_16a035487d98_17 e = .yes :=
  review_iff check_16a035487d98_17 e
example : tests check_16a035487d98_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

end LocalLaw.Supplement
