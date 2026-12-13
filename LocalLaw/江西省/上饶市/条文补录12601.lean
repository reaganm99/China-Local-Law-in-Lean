import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《上饶市婺源传统风貌保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0b3178a00e93
原文节选
第五条（节选）　市、县人民政府自然资源、住房城乡建设、文化和旅游、水利、林业、发展改革、财政、城市管理、农业农村、民政、文物、生态环境、消防救援等部门和机构，按照各自职责做好婺源传统风貌保护和传承工作。
按分工核对各方职责与具体任务
-/
def check_fb85eb19f931_5 : Rule :=
  ⟨"市、县人民政府自然资源、住房城乡建设、文化和旅游、水利、林业、发展改革、财政、城市管理、农业农村、民政、文物、生态环境、消防救援等部门和机构", "，按照各自职责", "做好婺源传统风貌保护和传承工作", .separate⟩
theorem rule_fb85eb19f931_5 (e : Record) :
    confirmed check_fb85eb19f931_5 e = true ↔ e.sameCase = true ∧
      e.scope check_fb85eb19f931_5.bodies check_fb85eb19f931_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_fb85eb19f931_5 e a = true :=
  confirmed_iff check_fb85eb19f931_5 e
example : tests check_fb85eb19f931_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
