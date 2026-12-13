import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文节选
第七条（节选）　市人民政府、秦安县人民政府发展改革、教育、公安、财政、自然资源、生态环境、住房和城乡建设、交通运输、水利、农业农村、文化旅游、林业草原、市场监管、应急管理等部门，在各自职责范围内做好大地湾遗址保护工作。
按分工核对各方职责与具体任务
-/
def check_a1631e0166f2_7 : Rule :=
  ⟨"市人民政府、秦安县人民政府发展改革、教育、公安、财政、自然资源、生态环境、住房和城乡建设、交通运输、水利、农业农村、文化旅游、林业草原、市场监管、应急管理等部门", "，在各自职责范围内", "做好大地湾遗址保护工作", .separate⟩
theorem rule_a1631e0166f2_7 (e : Record) :
    confirmed check_a1631e0166f2_7 e = true ↔ e.sameCase = true ∧
      e.scope check_a1631e0166f2_7.bodies check_a1631e0166f2_7.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_a1631e0166f2_7 e a = true :=
  confirmed_iff check_a1631e0166f2_7 e
example : tests check_a1631e0166f2_7 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
