import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《保定市清西陵保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e0ecf163bae
原文节选
第四条（节选）　文化广电和旅游、发展和改革、公安、应急管理、自然资源和规划、住房和城乡建设、生态环境、交通运输、市场监督管理、城市管理综合行政执法、行政审批、财政、农业农村等有关部门和西陵镇、梁格庄镇、高村镇、大龙华乡人民政府按照各自职责做好清西陵保护和管理的相关工作。
按分工核对各方职责与具体任务
-/
def check_4166e0b9b397_4 : Rule :=
  ⟨"文化广电和旅游、发展和改革、公安、应急管理、自然资源和规划、住房和城乡建设、生态环境、交通运输、市场监督管理、城市管理综合行政执法、行政审批、财政、农业农村等有关部门和西陵镇、梁格庄镇、高村镇、大龙华乡人民政府", "按照各自职责", "做好清西陵保护和管理的相关工作", .separate⟩
theorem rule_4166e0b9b397_4 (e : Record) :
    confirmed check_4166e0b9b397_4 e = true ↔ e.sameCase = true ∧
      e.scope check_4166e0b9b397_4.bodies check_4166e0b9b397_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_4166e0b9b397_4 e a = true :=
  confirmed_iff check_4166e0b9b397_4 e
example : tests check_4166e0b9b397_4 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
