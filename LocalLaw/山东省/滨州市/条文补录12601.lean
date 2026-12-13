import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第六条（节选）　发展改革、公安、财政、国土资源、住房和城乡建设、交通运输、水利、环保、旅游、人防、城管执法等有关部门和乡（镇）人民政府、街道办事处，应当按照各自职责共同做好城乡规划相关工作。
按分工核对职责与协同记录
-/
def check_0c9ba6bfcf7f_6 : Rule :=
  ⟨"发展改革、公安、财政、国土资源、住房和城乡建设、交通运输、水利、环保、旅游、人防、城管执法等有关部门和乡（镇）人民政府、街道办事处", "，应当按照各自职责", "共同做好城乡规划相关工作", .coordinated⟩
theorem rule_0c9ba6bfcf7f_6 (e : Record) :
    confirmed check_0c9ba6bfcf7f_6 e = true ↔ e.sameCase = true ∧
      e.scope check_0c9ba6bfcf7f_6.bodies check_0c9ba6bfcf7f_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_0c9ba6bfcf7f_6 e a = true :=
  confirmed_iff check_0c9ba6bfcf7f_6 e
example : tests check_0c9ba6bfcf7f_6 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

end LocalLaw.Supplement
