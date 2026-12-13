import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第五条（节选）　县级以上人民政府发展和改革、财政、公安、国土资源、住房和城乡建设（城乡规划）、水利、林业、环保、安监、工商、文物、物价等部门，在各自的职责范围内做好与公路相关的工作。
按分工核对各方职责与具体任务
-/
def check_42190a381f1e_5 : Rule :=
  ⟨"县级以上人民政府发展和改革、财政、公安、国土资源、住房和城乡建设（城乡规划）、水利、林业、环保、安监、工商、文物、物价等部门", "，在各自的职责范围内", "做好与公路相关的工作", .separate⟩
theorem rule_42190a381f1e_5 (e : Record) :
    confirmed check_42190a381f1e_5 e = true ↔ e.sameCase = true ∧
      e.scope check_42190a381f1e_5.bodies check_42190a381f1e_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_42190a381f1e_5 e a = true :=
  confirmed_iff check_42190a381f1e_5 e
example : tests check_42190a381f1e_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780fef7c482abb
原文节选
第五条（节选）　县级以上人民政府发展和改革、科学技术、工业和信息化、财政、教育、人力资源和社会保障等主管部门，在各自职责范围内做好创新驱动高质量发展相关工作。
按分工核对各方职责与具体任务
-/
def check_2a89dd8dc4c4_5 : Rule :=
  ⟨"县级以上人民政府发展和改革、科学技术、工业和信息化、财政、教育、人力资源和社会保障等主管部门", "，在各自职责范围内", "做好创新驱动高质量发展相关工作", .separate⟩
theorem rule_2a89dd8dc4c4_5 (e : Record) :
    confirmed check_2a89dd8dc4c4_5 e = true ↔ e.sameCase = true ∧
      e.scope check_2a89dd8dc4c4_5.bodies check_2a89dd8dc4c4_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_2a89dd8dc4c4_5 e a = true :=
  confirmed_iff check_2a89dd8dc4c4_5 e
example : tests check_2a89dd8dc4c4_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第九条（节选）　各级工商、财政、税务、物价、金融、公安等部门，应按照各自的职责，协同技术市场主管部门做好管理工作。
按分工核对职责与协同记录
-/
def check_6dd7ebcc7278_9 : Rule :=
  ⟨"各级工商、财政、税务、物价、金融、公安等部门", "，应按照各自的职责，", "协同技术市场主管部门做好管理工作", .coordinated⟩
theorem rule_6dd7ebcc7278_9 (e : Record) :
    confirmed check_6dd7ebcc7278_9 e = true ↔ e.sameCase = true ∧
      e.scope check_6dd7ebcc7278_9.bodies check_6dd7ebcc7278_9.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_6dd7ebcc7278_9 e a = true :=
  confirmed_iff check_6dd7ebcc7278_9 e
example : tests check_6dd7ebcc7278_9 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

/- 《山西省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019305e712a8589b
原文节选
第五条（节选）　县级以上人民政府水行政、生态环境、住房和城乡建设、农业农村、发展改革、应急管理、林业和草原、文化和旅游、教育、科技、工业和信息化、公安、财政、人力资源和社会保障、自然资源、交通运输、商务、文物、能源、气象等有关部门，按照各自职责做好黄河流域生态保护和高质量发展相关工作。
按分工核对各方职责与具体任务
-/
def check_e0ce3311300c_5 : Rule :=
  ⟨"县级以上人民政府水行政、生态环境、住房和城乡建设、农业农村、发展改革、应急管理、林业和草原、文化和旅游、教育、科技、工业和信息化、公安、财政、人力资源和社会保障、自然资源、交通运输、商务、文物、能源、气象等有关部门", "，按照各自职责", "做好黄河流域生态保护和高质量发展相关工作", .separate⟩
theorem rule_e0ce3311300c_5 (e : Record) :
    confirmed check_e0ce3311300c_5 e = true ↔ e.sameCase = true ∧
      e.scope check_e0ce3311300c_5.bodies check_e0ce3311300c_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_e0ce3311300c_5 e a = true :=
  confirmed_iff check_e0ce3311300c_5 e
example : tests check_e0ce3311300c_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
