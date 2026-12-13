import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第十七条（节选）　行业领域主管部门应当对本领域突出问题开展排查整治，发现有组织犯罪等线索，及时报告公安机关。
明示主体的整句履行义务
-/
def check_f044ec505346_17 : Rule :=
  ⟨"行业领域主管部门", "行业领域主管部门", "", "对本领域突出问题开展排查整治，发现有组织犯罪等线索，及时报告公安机关", .duty⟩
theorem rule_f044ec505346_17 (e : Evidence) :
    review check_f044ec505346_17 e = outcome check_f044ec505346_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_f044ec505346_17.context = .yes ∧ e.party check_f044ec505346_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f044ec505346_17.action = .yes ∧ qualification check_f044ec505346_17 e = .yes :=
  review_iff check_f044ec505346_17 e
example : tests check_f044ec505346_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
