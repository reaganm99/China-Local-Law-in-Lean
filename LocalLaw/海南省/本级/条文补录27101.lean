import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601733305bd130fd9
原文节选
第八条（节选）　妇女联合会应当结合工作对象的特点，向广大妇女、家庭成员宣传男女平等基本国策，普及反家庭暴力知识，维护平等、和睦、文明的家庭关系。
整句前提与履行义务
-/
def check_e7f397a13336_8 : Rule :=
  ⟨"妇女联合会", "妇女联合会", "", "结合工作对象的特点，向广大妇女、家庭成员宣传男女平等基本国策，普及反家庭暴力知识，维护平等、和睦、文明的家庭关系", .duty⟩
theorem rule_e7f397a13336_8 (e : Evidence) :
    review check_e7f397a13336_8 e = outcome check_e7f397a13336_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7f397a13336_8.context = .yes ∧ e.party check_e7f397a13336_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7f397a13336_8.action = .yes ∧ qualification check_e7f397a13336_8 e = .yes :=
  review_iff check_e7f397a13336_8 e
example : tests check_e7f397a13336_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
