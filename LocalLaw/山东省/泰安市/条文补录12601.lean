import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第十一条（节选）　发展改革、教育、公安、司法、财政、自然资源和规划、住房城乡建设、农业农村、文化和旅游、应急、市场监管、大数据、消防救援等部门单位，应当按照各自职责做好居家和社区养老服务相关工作。
按分工核对各方职责与具体任务
-/
def check_640fdb30557a_11 : Rule :=
  ⟨"发展改革、教育、公安、司法、财政、自然资源和规划、住房城乡建设、农业农村、文化和旅游、应急、市场监管、大数据、消防救援等部门单位", "，应当按照各自职责", "做好居家和社区养老服务相关工作", .separate⟩
theorem rule_640fdb30557a_11 (e : Record) :
    confirmed check_640fdb30557a_11 e = true ↔ e.sameCase = true ∧
      e.scope check_640fdb30557a_11.bodies check_640fdb30557a_11.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_640fdb30557a_11 e a = true :=
  confirmed_iff check_640fdb30557a_11 e
example : tests check_640fdb30557a_11 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
