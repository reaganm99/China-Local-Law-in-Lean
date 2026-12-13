import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文节选
第五条（节选）　发展改革、自然资源和规划、财政、住房城乡建设、公安、交通运输、林业、水利等有关行政主管部门，按照各自职责做好城市绿化工作。
按分工核对各方职责与具体任务
-/
def check_7b62e7946981_5 : Rule :=
  ⟨"发展改革、自然资源和规划、财政、住房城乡建设、公安、交通运输、林业、水利等有关行政主管部门", "，按照各自职责", "做好城市绿化工作", .separate⟩
theorem rule_7b62e7946981_5 (e : Record) :
    confirmed check_7b62e7946981_5 e = true ↔ e.sameCase = true ∧
      e.scope check_7b62e7946981_5.bodies check_7b62e7946981_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_7b62e7946981_5 e a = true :=
  confirmed_iff check_7b62e7946981_5 e
example : tests check_7b62e7946981_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
