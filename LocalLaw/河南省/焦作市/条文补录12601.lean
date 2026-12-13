import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文节选
第六条（节选）　市、相关县（市）、区发展改革、工业和信息化、民族宗教、公安、民政、财政、生态环境、住房城乡建设、交通运输、水行政、林业、农业农村、文化广电和旅游、市场监管、应急、体育、城市绿化等有关部门，按照各自职责做好北山生态环境保护监督管理工作。
按分工核对各方职责与具体任务
-/
def check_1083206f7556_6 : Rule :=
  ⟨"市、相关县（市）、区发展改革、工业和信息化、民族宗教、公安、民政、财政、生态环境、住房城乡建设、交通运输、水行政、林业、农业农村、文化广电和旅游、市场监管、应急、体育、城市绿化等有关部门", "，按照各自职责", "做好北山生态环境保护监督管理工作", .separate⟩
theorem rule_1083206f7556_6 (e : Record) :
    confirmed check_1083206f7556_6 e = true ↔ e.sameCase = true ∧
      e.scope check_1083206f7556_6.bodies check_1083206f7556_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_1083206f7556_6 e a = true :=
  confirmed_iff check_1083206f7556_6 e
example : tests check_1083206f7556_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
