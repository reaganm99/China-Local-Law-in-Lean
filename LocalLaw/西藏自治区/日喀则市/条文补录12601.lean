import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《日喀则市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84fd930d31fc
原文节选
第七条（节选）　网信、发展改革、教育、公安、民政、自然资源、生态环境、交通运输、农业农村、商务、文化、旅游、城市管理和综合执法、市场监督管理等部门，应当按照各自职责做好文明行为促进相关工作。
按分工核对各方职责与具体任务
-/
def check_70d7f58dc077_7 : Rule :=
  ⟨"网信、发展改革、教育、公安、民政、自然资源、生态环境、交通运输、农业农村、商务、文化、旅游、城市管理和综合执法、市场监督管理等部门", "，应当按照各自职责", "做好文明行为促进相关工作", .separate⟩
theorem rule_70d7f58dc077_7 (e : Record) :
    confirmed check_70d7f58dc077_7 e = true ↔ e.sameCase = true ∧
      e.scope check_70d7f58dc077_7.bodies check_70d7f58dc077_7.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_70d7f58dc077_7 e a = true :=
  confirmed_iff check_70d7f58dc077_7 e
example : tests check_70d7f58dc077_7 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第九条（节选）　市、县（区）发展改革、经济信息化、公安、民政、财政、自然资源、生态环境、卫生健康、应急管理、市场监管、城市管理、消防救援等部门，按照各自职责，做好物业管理活动相关监督管理工作。
按分工核对各方职责与具体任务
-/
def check_b6f896f333dd_9 : Rule :=
  ⟨"市、县（区）发展改革、经济信息化、公安、民政、财政、自然资源、生态环境、卫生健康、应急管理、市场监管、城市管理、消防救援等部门", "，按照各自职责，", "做好物业管理活动相关监督管理工作", .separate⟩
theorem rule_b6f896f333dd_9 (e : Record) :
    confirmed check_b6f896f333dd_9 e = true ↔ e.sameCase = true ∧
      e.scope check_b6f896f333dd_9.bodies check_b6f896f333dd_9.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_b6f896f333dd_9 e a = true :=
  confirmed_iff check_b6f896f333dd_9 e
example : tests check_b6f896f333dd_9 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
