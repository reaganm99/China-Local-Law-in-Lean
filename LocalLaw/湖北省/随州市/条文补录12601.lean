import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《随州市曾随文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ae981d2880
原文节选
第五条（节选）　发展和改革、教育、公安、财政、自然资源和规划、生态环境、住房和城乡建设、交通运输、水利和湖泊、农业农村等部门，应当在各自的职责范围内，依法做好曾随文化遗址的保护工作。
按分工核对各方职责与具体任务
-/
def check_8fa10b9555eb_5 : Rule :=
  ⟨"发展和改革、教育、公安、财政、自然资源和规划、生态环境、住房和城乡建设、交通运输、水利和湖泊、农业农村等部门", "，应当在各自的职责范围内，", "依法做好曾随文化遗址的保护工作", .separate⟩
theorem rule_8fa10b9555eb_5 (e : Record) :
    confirmed check_8fa10b9555eb_5 e = true ↔ e.sameCase = true ∧
      e.scope check_8fa10b9555eb_5.bodies check_8fa10b9555eb_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_8fa10b9555eb_5 e a = true :=
  confirmed_iff check_8fa10b9555eb_5 e
example : tests check_8fa10b9555eb_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
