import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文节选
第三条（节选）　气象灾害防御工作应当坚持人民至上、生命至上，坚持以防为主、科学防御、防灾抗灾救灾相结合，实行党委领导、政府主导、分级负责、部门联动、区域协同、社会参与的工作机制。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_12e4d23439a2_3 : Rule :=
  ⟨"气象灾害防御工作", "气象灾害防御工作", "", "坚持人民至上、生命至上，坚持以防为主、科学防御、防灾抗灾救灾相结合，实行党委领导、政府主导、分级负责、部门联动、区域协同、社会参与的工作机制", .duty⟩
theorem rule_12e4d23439a2_3 (e : Evidence) :
    review check_12e4d23439a2_3 e = outcome check_12e4d23439a2_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_12e4d23439a2_3.context = .yes ∧ e.party check_12e4d23439a2_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12e4d23439a2_3.action = .yes ∧ qualification check_12e4d23439a2_3 e = .yes :=
  review_iff check_12e4d23439a2_3 e
example : tests check_12e4d23439a2_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
