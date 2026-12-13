import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第二十四条（节选）　非经国家文物行政管理部门特别许可，任何外国人（包括外国留学生、进修生等）或外国团体不得在本市境内进行考古调查、采集标本和发掘工作。
适用语境与禁止行为
-/
def check_12c9344db151_24 : Rule :=
  ⟨"非经国家文物行政管理部门特别许可", "任何外国人（包括外国留学生、进修生等）或外国团体", "", "在本市境内进行考古调查、采集标本和发掘工作", .ban⟩
theorem rule_12c9344db151_24 (e : Evidence) :
    review check_12c9344db151_24 e = outcome check_12c9344db151_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_12c9344db151_24.context = .yes ∧ e.party check_12c9344db151_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12c9344db151_24.action = .yes ∧ qualification check_12c9344db151_24 e = .yes :=
  review_iff check_12c9344db151_24 e
example : tests check_12c9344db151_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
