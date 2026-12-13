import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《邵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9c33800056c
原文节选
第十条（节选）　教育行政主管部门和教育机构应当将文明行为培养纳入教育教学内容，制定文明行为守则，加强师德师风建设，开展文明行为教育和实践活动，提升学生文明素养。
明示主体的整句履行义务
-/
def check_e495f8387536_10 : Rule :=
  ⟨"教育行政主管部门和教育机构", "教育行政主管部门和教育机构", "", "将文明行为培养纳入教育教学内容，制定文明行为守则，加强师德师风建设，开展文明行为教育和实践活动，提升学生文明素养", .duty⟩
theorem rule_e495f8387536_10 (e : Evidence) :
    review check_e495f8387536_10 e = outcome check_e495f8387536_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_e495f8387536_10.context = .yes ∧ e.party check_e495f8387536_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e495f8387536_10.action = .yes ∧ qualification check_e495f8387536_10 e = .yes :=
  review_iff check_e495f8387536_10 e
example : tests check_e495f8387536_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
