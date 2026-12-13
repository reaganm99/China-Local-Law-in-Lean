import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
原文节选
第五条（节选）　发展改革、自然资源和规划、住房和城乡建设、财政、公安、市场监督管理、应急管理、综合行政执法、卫生健康、生态环境、水利、消防救援、国有资产监督管理等有关部门，按照各自职责做好轨道交通运营有关监督管理工作。
按分工核对各方职责与具体任务
-/
def check_f0df844969d1_5 : Rule :=
  ⟨"发展改革、自然资源和规划、住房和城乡建设、财政、公安、市场监督管理、应急管理、综合行政执法、卫生健康、生态环境、水利、消防救援、国有资产监督管理等有关部门", "，按照各自职责", "做好轨道交通运营有关监督管理工作", .separate⟩
theorem rule_f0df844969d1_5 (e : Record) :
    confirmed check_f0df844969d1_5 e = true ↔ e.sameCase = true ∧
      e.scope check_f0df844969d1_5.bodies check_f0df844969d1_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_f0df844969d1_5 e a = true :=
  confirmed_iff check_f0df844969d1_5 e
example : tests check_f0df844969d1_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
