import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第六条（节选）　县级以上人民政府发展改革、财政、自然资源、规划建设、工业和信息化、公安、市场监管、水利、生态环境、农业农村、应急、林业等部门，在各自职责范围内做好公路相关工作。
按分工核对各方职责与具体任务
-/
def check_fe13ece2359a_6 : Rule :=
  ⟨"县级以上人民政府发展改革、财政、自然资源、规划建设、工业和信息化、公安、市场监管、水利、生态环境、农业农村、应急、林业等部门", "，在各自职责范围内", "做好公路相关工作", .separate⟩
theorem rule_fe13ece2359a_6 (e : Record) :
    confirmed check_fe13ece2359a_6 e = true ↔ e.sameCase = true ∧
      e.scope check_fe13ece2359a_6.bodies check_fe13ece2359a_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_fe13ece2359a_6 e a = true :=
  confirmed_iff check_fe13ece2359a_6 e
example : tests check_fe13ece2359a_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第六条（节选）　发展改革、工业和信息化、财政、市场监管、国资、税务、科技、网信、公安等部门，在各自职责范围内负责数据流通交易促进工作。
按分工核对各方职责与具体任务
-/
def check_10153274ecca_6 : Rule :=
  ⟨"发展改革、工业和信息化、财政、市场监管、国资、税务、科技、网信、公安等部门", "，在各自职责范围内", "负责数据流通交易促进工作", .separate⟩
theorem rule_10153274ecca_6 (e : Record) :
    confirmed check_10153274ecca_6 e = true ↔ e.sameCase = true ∧
      e.scope check_10153274ecca_6.bodies check_10153274ecca_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_10153274ecca_6 e a = true :=
  confirmed_iff check_10153274ecca_6 e
example : tests check_10153274ecca_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
