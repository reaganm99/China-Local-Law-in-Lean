import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《荆门市苏家垄遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb305019e06d95e873d83
原文节选
第五条（节选）　荆门市、京山市发展改革、教育、公安、财政、自然资源、生态环境、城乡建设、交通运输、水行政、农业农村、应急管理、市场监督管理、行政审批、知识产权等相关主管部门，应当在各自职责范围内做好苏家垄遗址保护相关工作。
按分工核对各方职责与具体任务
-/
def check_4fc121543f21_5 : Rule :=
  ⟨"荆门市、京山市发展改革、教育、公安、财政、自然资源、生态环境、城乡建设、交通运输、水行政、农业农村、应急管理、市场监督管理、行政审批、知识产权等相关主管部门", "，应当在各自职责范围内", "做好苏家垄遗址保护相关工作", .separate⟩
theorem rule_4fc121543f21_5 (e : Record) :
    confirmed check_4fc121543f21_5 e = true ↔ e.sameCase = true ∧
      e.scope check_4fc121543f21_5.bodies check_4fc121543f21_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_4fc121543f21_5 e a = true :=
  confirmed_iff check_4fc121543f21_5 e
example : tests check_4fc121543f21_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
