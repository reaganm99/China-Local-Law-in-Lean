import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第四十九条（节选）　对于产权多元化或者出租房屋较多的旧住宅区，可以在居（村）民委员会指导下，由业主代表、产权单位代表、承租人代表等联合组成协商议事组织，进行自治管理。
同一事项的主体范围与选择办理
-/
def check_81d0ef21968e_49 : Rule :=
  ⟨"对于产权多元化或者出租房屋较多的旧住宅区", "依原条核实的行为主体或事项", "", "在居（村）民委员会指导下，由业主代表、产权单位代表、承租人代表等联合组成协商议事组织，进行自治管理", .choice⟩
theorem rule_81d0ef21968e_49 (e : Evidence) :
    review check_81d0ef21968e_49 e = outcome check_81d0ef21968e_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_81d0ef21968e_49.context = .yes ∧ e.party check_81d0ef21968e_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81d0ef21968e_49.action = .yes ∧ qualification check_81d0ef21968e_49 e = .yes :=
  review_iff check_81d0ef21968e_49 e
example : tests check_81d0ef21968e_49 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
