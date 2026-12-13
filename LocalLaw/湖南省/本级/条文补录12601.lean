import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第六条（节选）　县级以上人民政府教育、科技、工业和信息化、公安、财政、人力资源和社会保障、自然资源、住房和城乡建设、交通运输、农业农村、文化和旅游、卫生健康、应急管理、林业、体育、气象等有关部门依照各自职责做好通用航空相关工作。
按分工核对各方职责与具体任务
-/
def check_32d2c9be3bea_6 : Rule :=
  ⟨"县级以上人民政府教育、科技、工业和信息化、公安、财政、人力资源和社会保障、自然资源、住房和城乡建设、交通运输、农业农村、文化和旅游、卫生健康、应急管理、林业、体育、气象等有关部门", "依照各自职责", "做好通用航空相关工作", .separate⟩
theorem rule_32d2c9be3bea_6 (e : Record) :
    confirmed check_32d2c9be3bea_6 e = true ↔ e.sameCase = true ∧
      e.scope check_32d2c9be3bea_6.bodies check_32d2c9be3bea_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_32d2c9be3bea_6 e a = true :=
  confirmed_iff check_32d2c9be3bea_6 e
example : tests check_32d2c9be3bea_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05732d8527ee9
原文节选
第五条（节选）　县级以上人民政府发展和改革、财政、住房和城乡建设、卫生健康、城市管理、农业农村、林业、交通运输、公安等有关部门，应当按照各自职责做好饮用水水源保护有关工作。
按分工核对各方职责与具体任务
-/
def check_f37370784f9c_5 : Rule :=
  ⟨"县级以上人民政府发展和改革、财政、住房和城乡建设、卫生健康、城市管理、农业农村、林业、交通运输、公安等有关部门", "，应当按照各自职责", "做好饮用水水源保护有关工作", .separate⟩
theorem rule_f37370784f9c_5 (e : Record) :
    confirmed check_f37370784f9c_5 e = true ↔ e.sameCase = true ∧
      e.scope check_f37370784f9c_5.bodies check_f37370784f9c_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_f37370784f9c_5 e a = true :=
  confirmed_iff check_f37370784f9c_5 e
example : tests check_f37370784f9c_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
