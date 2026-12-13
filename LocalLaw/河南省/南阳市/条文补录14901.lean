import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当制定重污染天气应急预案，向社会公布并向上一级人民政府生态环境主管部门备案。
明示主体的整句履行义务
-/
def check_3c1549533e0f_35 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "制定重污染天气应急预案，向社会公布并向上一级人民政府生态环境主管部门备案", .duty⟩
theorem rule_3c1549533e0f_35 (e : Evidence) :
    review check_3c1549533e0f_35 e = outcome check_3c1549533e0f_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c1549533e0f_35.context = .yes ∧ e.party check_3c1549533e0f_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c1549533e0f_35.action = .yes ∧ qualification check_3c1549533e0f_35 e = .yes :=
  review_iff check_3c1549533e0f_35 e
example : tests check_3c1549533e0f_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南阳市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f35c00d564c0
原文节选
第六条（节选）　学校应当建立由主要负责人、部门负责人、食品安全管理人员、教师代表、家长委员会代表等组成的食品安全管理委员会，建立健全食品安全管理制度，明确食品安全管理委员会和相关人员工作职责，做好学校食堂日常监督管理等工作，及时消除安全隐患。
明示主体的整句履行义务
-/
def check_8770546c87ce_6 : Rule :=
  ⟨"学校", "学校", "", "建立由主要负责人、部门负责人、食品安全管理人员、教师代表、家长委员会代表等组成的食品安全管理委员会，建立健全食品安全管理制度，明确食品安全管理委员会和相关人员工作职责，做好学校食堂日常监督管理等工作，及时消除安全隐患", .duty⟩
theorem rule_8770546c87ce_6 (e : Evidence) :
    review check_8770546c87ce_6 e = outcome check_8770546c87ce_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_8770546c87ce_6.context = .yes ∧ e.party check_8770546c87ce_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8770546c87ce_6.action = .yes ∧ qualification check_8770546c87ce_6 e = .yes :=
  review_iff check_8770546c87ce_6 e
example : tests check_8770546c87ce_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
