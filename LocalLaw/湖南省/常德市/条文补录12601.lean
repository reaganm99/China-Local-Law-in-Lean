import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《常德市城市河湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516
原文节选
第五条（节选）　住房和城乡建设、自然资源规划、城市管理、水行政、交通运输、农业农村、林业、发展和改革、市场监督管理、卫生健康、财政、公安等部门，依据各自职责，做好城市河湖环境保护工作。
按分工核对各方职责与具体任务
-/
def check_9be2a5f6bec0_5 : Rule :=
  ⟨"住房和城乡建设、自然资源规划、城市管理、水行政、交通运输、农业农村、林业、发展和改革、市场监督管理、卫生健康、财政、公安等部门", "，依据各自职责，", "做好城市河湖环境保护工作", .separate⟩
theorem rule_9be2a5f6bec0_5 (e : Record) :
    confirmed check_9be2a5f6bec0_5 e = true ↔ e.sameCase = true ∧
      e.scope check_9be2a5f6bec0_5.bodies check_9be2a5f6bec0_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_9be2a5f6bec0_5 e a = true :=
  confirmed_iff check_9be2a5f6bec0_5 e
example : tests check_9be2a5f6bec0_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《常德市西洞庭湖国际重要湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061075dde050f
原文节选
第四条（节选）　发展与改革、自然资源和规划、生态环境、水行政、农业农村、交通运输、教育、卫生健康、文化旅游广电体育、公安、财政等部门依据各自职责，做好湿地保护相关工作。
按分工核对各方职责与具体任务
-/
def check_721238442bfd_4 : Rule :=
  ⟨"发展与改革、自然资源和规划、生态环境、水行政、农业农村、交通运输、教育、卫生健康、文化旅游广电体育、公安、财政等部门", "依据各自职责，", "做好湿地保护相关工作", .separate⟩
theorem rule_721238442bfd_4 (e : Record) :
    confirmed check_721238442bfd_4 e = true ↔ e.sameCase = true ∧
      e.scope check_721238442bfd_4.bodies check_721238442bfd_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_721238442bfd_4 e a = true :=
  confirmed_iff check_721238442bfd_4 e
example : tests check_721238442bfd_4 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
