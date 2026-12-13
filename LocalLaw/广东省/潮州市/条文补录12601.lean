import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《潮州市工艺美术保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957ed8c03676
原文节选
第五条（节选）　市、县（区）发展和改革、文化旅游、市场监督管理、自然资源、住房和城乡建设、人力资源和社会保障、科技、教育、公安等有关部门，应当按照各自职责做好工艺美术的保护、促进工作。
按分工核对各方职责与具体任务
-/
def check_bf899bf67042_5 : Rule :=
  ⟨"市、县（区）发展和改革、文化旅游、市场监督管理、自然资源、住房和城乡建设、人力资源和社会保障、科技、教育、公安等有关部门", "，应当按照各自职责", "做好工艺美术的保护、促进工作", .separate⟩
theorem rule_bf899bf67042_5 (e : Record) :
    confirmed check_bf899bf67042_5 e = true ↔ e.sameCase = true ∧
      e.scope check_bf899bf67042_5.bodies check_bf899bf67042_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_bf899bf67042_5 e a = true :=
  confirmed_iff check_bf899bf67042_5 e
example : tests check_bf899bf67042_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
