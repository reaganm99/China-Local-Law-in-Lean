import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第十五条（节选）　公共信用信息提供单位应当按照公共信用信息目录及时、准确、完整地向社会信用主管部门提供公共信用信息，
首项明确行为的履行义务
-/
def check_14e16e130e0d_15 : Rule :=
  ⟨"本条适用范围与共同条件", "公共信用信息提供单位", "", "按照公共信用信息目录及时、准确、完整地向社会信用主管部门提供公共信用信息", .duty⟩
theorem rule_14e16e130e0d_15 (e : Evidence) :
    review check_14e16e130e0d_15 e = outcome check_14e16e130e0d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_14e16e130e0d_15.context = .yes ∧ e.party check_14e16e130e0d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14e16e130e0d_15.action = .yes ∧ qualification check_14e16e130e0d_15 e = .yes :=
  review_iff check_14e16e130e0d_15 e
example : tests check_14e16e130e0d_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邢台市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d900b391049a
原文节选
第六条（节选）　市、县级人民政府应当加强领导，
首项明确行为的履行义务
-/
def check_2e91f1077eee_6 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县级人民政府", "", "加强领导", .duty⟩
theorem rule_2e91f1077eee_6 (e : Evidence) :
    review check_2e91f1077eee_6 e = outcome check_2e91f1077eee_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e91f1077eee_6.context = .yes ∧ e.party check_2e91f1077eee_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e91f1077eee_6.action = .yes ∧ qualification check_2e91f1077eee_6 e = .yes :=
  review_iff check_2e91f1077eee_6 e
example : tests check_2e91f1077eee_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
