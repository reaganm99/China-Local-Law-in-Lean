import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《西安城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601956014ec65531b
原文节选
第四条（节选）　文物、资源规划、住建、城管、水行政、文化旅游、生态环境、公安等部门，按照各自职责做好西安城墙的保护工作。
按分工核对各方职责与具体任务
-/
def check_277ff1d04d15_4 : Rule :=
  ⟨"文物、资源规划、住建、城管、水行政、文化旅游、生态环境、公安等部门", "，按照各自职责", "做好西安城墙的保护工作", .separate⟩
theorem rule_277ff1d04d15_4 (e : Record) :
    confirmed check_277ff1d04d15_4 e = true ↔ e.sameCase = true ∧
      e.scope check_277ff1d04d15_4.bodies check_277ff1d04d15_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_277ff1d04d15_4 e a = true :=
  confirmed_iff check_277ff1d04d15_4 e
example : tests check_277ff1d04d15_4 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文节选
第六条（节选）　发改、财政、市场监管、公安、城管、应急、资源规划、外事、文化旅游、住建、交通、教育、人社、卫生健康、科技、民政、体育、投资、统计、消防救援、博览事务、国际贸易促进等部门和机构，按照各自职责，做好会展业发展的相关工作。
按分工核对各方职责与具体任务
-/
def check_e3e6db7db8c6_6 : Rule :=
  ⟨"发改、财政、市场监管、公安、城管、应急、资源规划、外事、文化旅游、住建、交通、教育、人社、卫生健康、科技、民政、体育、投资、统计、消防救援、博览事务、国际贸易促进等部门和机构", "，按照各自职责，", "做好会展业发展的相关工作", .separate⟩
theorem rule_e3e6db7db8c6_6 (e : Record) :
    confirmed check_e3e6db7db8c6_6 e = true ↔ e.sameCase = true ∧
      e.scope check_e3e6db7db8c6_6.bodies check_e3e6db7db8c6_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_e3e6db7db8c6_6 e a = true :=
  confirmed_iff check_e3e6db7db8c6_6 e
example : tests check_e3e6db7db8c6_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第四条（节选）　发改、财政、资源规划、生态环境、水行政、工信、城管、市场监管、公安、应急等部门，按照各自职责做好民用建筑节能相关管理工作。
按分工核对各方职责与具体任务
-/
def check_954c46650cc6_4 : Rule :=
  ⟨"发改、财政、资源规划、生态环境、水行政、工信、城管、市场监管、公安、应急等部门", "，按照各自职责", "做好民用建筑节能相关管理工作", .separate⟩
theorem rule_954c46650cc6_4 (e : Record) :
    confirmed check_954c46650cc6_4 e = true ↔ e.sameCase = true ∧
      e.scope check_954c46650cc6_4.bodies check_954c46650cc6_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_954c46650cc6_4 e a = true :=
  confirmed_iff check_954c46650cc6_4 e
example : tests check_954c46650cc6_4 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第三条（节选）　工商、财政、税务、审计、监察、公安等部门应按照各自的职责，协助统计机构做好统计管理工作。
按分工核对职责与配合记录
-/
def check_96b0e35bfeda_3 : Rule :=
  ⟨"工商、财政、税务、审计、监察、公安等部门", "应按照各自的职责，", "协助统计机构做好统计管理工作", .support⟩
theorem rule_96b0e35bfeda_3 (e : Record) :
    confirmed check_96b0e35bfeda_3 e = true ↔ e.sameCase = true ∧
      e.scope check_96b0e35bfeda_3.bodies check_96b0e35bfeda_3.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_96b0e35bfeda_3 e a = true :=
  confirmed_iff check_96b0e35bfeda_3 e
example : tests check_96b0e35bfeda_3 =
    [true, false, false, false, false, false, false, false, true, false, true] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第五条（节选）　发改、资源规划、住建、财政、生态环境、市场监管、应急、公安等部门，按照各自职责，做好集中供热的相关监督管理工作。
按分工核对各方职责与具体任务
-/
def check_e4c0864c3966_5 : Rule :=
  ⟨"发改、资源规划、住建、财政、生态环境、市场监管、应急、公安等部门", "，按照各自职责，", "做好集中供热的相关监督管理工作", .separate⟩
theorem rule_e4c0864c3966_5 (e : Record) :
    confirmed check_e4c0864c3966_5 e = true ↔ e.sameCase = true ∧
      e.scope check_e4c0864c3966_5.bodies check_e4c0864c3966_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_e4c0864c3966_5 e a = true :=
  confirmed_iff check_e4c0864c3966_5 e
example : tests check_e4c0864c3966_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文节选
第四条（节选）　生态环境、公安、交通、资源规划、农业、文化旅游、卫生健康等部门，按照各自职责，协同做好黑河引水系统的保护工作。
按分工核对职责与协同记录
-/
def check_f1c3fa3435d7_4 : Rule :=
  ⟨"生态环境、公安、交通、资源规划、农业、文化旅游、卫生健康等部门", "，按照各自职责，", "协同做好黑河引水系统的保护工作", .coordinated⟩
theorem rule_f1c3fa3435d7_4 (e : Record) :
    confirmed check_f1c3fa3435d7_4 e = true ↔ e.sameCase = true ∧
      e.scope check_f1c3fa3435d7_4.bodies check_f1c3fa3435d7_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_f1c3fa3435d7_4 e a = true :=
  confirmed_iff check_f1c3fa3435d7_4 e
example : tests check_f1c3fa3435d7_4 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

end LocalLaw.Supplement
