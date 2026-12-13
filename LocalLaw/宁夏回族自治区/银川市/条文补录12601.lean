import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《银川市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2c0fa21b7
原文节选
第四条（节选）　发展和改革、财政、建设、城管、交通、土地、规划、水利、农牧、矿产资源等行政管理部门，按照各自职责协同作好古树名木的保护管理工作。
按分工核对职责与协同记录
-/
def check_43ae04c9d50b_4 : Rule :=
  ⟨"发展和改革、财政、建设、城管、交通、土地、规划、水利、农牧、矿产资源等行政管理部门", "，按照各自职责", "协同作好古树名木的保护管理工作", .coordinated⟩
theorem rule_43ae04c9d50b_4 (e : Record) :
    confirmed check_43ae04c9d50b_4 e = true ↔ e.sameCase = true ∧
      e.scope check_43ae04c9d50b_4.bodies check_43ae04c9d50b_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_43ae04c9d50b_4 e a = true :=
  confirmed_iff check_43ae04c9d50b_4 e
example : tests check_43ae04c9d50b_4 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

end LocalLaw.Supplement
