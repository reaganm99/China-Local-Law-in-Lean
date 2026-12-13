import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文节选
第十一条（节选）　市、县（市、区）人民政府应当加大扬尘污染执法力度，组织建立公安、生态环境、交通运输、住房和城乡建设、城市管理和综合执法等相关行政主管部门之间的联动执法机制，依法惩处扬尘污染违法行为。
明示主体的整句履行义务
-/
def check_7915c59f7f4d_11 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "加大扬尘污染执法力度，组织建立公安、生态环境、交通运输、住房和城乡建设、城市管理和综合执法等相关行政主管部门之间的联动执法机制，依法惩处扬尘污染违法行为", .duty⟩
theorem rule_7915c59f7f4d_11 (e : Evidence) :
    review check_7915c59f7f4d_11 e = outcome check_7915c59f7f4d_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_7915c59f7f4d_11.context = .yes ∧ e.party check_7915c59f7f4d_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7915c59f7f4d_11.action = .yes ∧ qualification check_7915c59f7f4d_11 e = .yes :=
  review_iff check_7915c59f7f4d_11 e
example : tests check_7915c59f7f4d_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文节选
第三十四条（节选）　市、县（市、区）人民政府及有关单位应当建立健全困难帮扶制度，对因文明行为或者在文明行为促进工作中受到县级以上表彰或者奖励的公民在就业、住房、贷款、医疗、教育等方面的实际困难采取措施优先解决，维护其合法权益。
明示主体的整句履行义务
-/
def check_72aa8655c830_34 : Rule :=
  ⟨"市、县（市、区）人民政府及有关单位", "市、县（市、区）人民政府及有关单位", "", "建立健全困难帮扶制度，对因文明行为或者在文明行为促进工作中受到县级以上表彰或者奖励的公民在就业、住房、贷款、医疗、教育等方面的实际困难采取措施优先解决，维护其合法权益", .duty⟩
theorem rule_72aa8655c830_34 (e : Evidence) :
    review check_72aa8655c830_34 e = outcome check_72aa8655c830_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_72aa8655c830_34.context = .yes ∧ e.party check_72aa8655c830_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72aa8655c830_34.action = .yes ∧ qualification check_72aa8655c830_34 e = .yes :=
  review_iff check_72aa8655c830_34 e
example : tests check_72aa8655c830_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
