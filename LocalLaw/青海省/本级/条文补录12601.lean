import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《青海省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584d60d0b0fe8
原文节选
第四条（节选）　县级以上人民政府其他有关部门，在各自职责范围内负责促进中小企业发展工作。
按分工核对各方职责与具体任务
-/
def check_a8c0584e3717_4 : Rule :=
  ⟨"县级以上人民政府其他有关部门", "，在各自职责范围内", "负责促进中小企业发展工作", .separate⟩
theorem rule_a8c0584e3717_4 (e : Record) :
    confirmed check_a8c0584e3717_4 e = true ↔ e.sameCase = true ∧
      e.scope check_a8c0584e3717_4.bodies check_a8c0584e3717_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_a8c0584e3717_4 e a = true :=
  confirmed_iff check_a8c0584e3717_4 e
example : tests check_a8c0584e3717_4 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第五条（节选）　县级以上人民政府发展改革、公安、财政、自然资源、生态环境、住房城乡建设、水利、农业农村、应急管理、卫生健康、林草、市场监管等部门，按照职责分工，依法开展公路保护相关工作。
按分工核对各方职责与具体任务
-/
def check_15f3f914075c_5 : Rule :=
  ⟨"县级以上人民政府发展改革、公安、财政、自然资源、生态环境、住房城乡建设、水利、农业农村、应急管理、卫生健康、林草、市场监管等部门", "，按照职责分工，", "依法开展公路保护相关工作", .separate⟩
theorem rule_15f3f914075c_5 (e : Record) :
    confirmed check_15f3f914075c_5 e = true ↔ e.sameCase = true ∧
      e.scope check_15f3f914075c_5.bodies check_15f3f914075c_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_15f3f914075c_5 e a = true :=
  confirmed_iff check_15f3f914075c_5 e
example : tests check_15f3f914075c_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第七条（节选）　县级以上人民政府发展改革、教育行政、科技、民族宗教、公安、民政、司法行政、财政、人力资源和社会保障、卫生健康、市场监督管理、文化和旅游、交通运输、广播电视等有关部门，应当按照职责分工做好未成年人保护工作。
按分工核对各方职责与具体任务
-/
def check_d6fcc620bbf9_7 : Rule :=
  ⟨"县级以上人民政府发展改革、教育行政、科技、民族宗教、公安、民政、司法行政、财政、人力资源和社会保障、卫生健康、市场监督管理、文化和旅游、交通运输、广播电视等有关部门", "，应当按照职责分工", "做好未成年人保护工作", .separate⟩
theorem rule_d6fcc620bbf9_7 (e : Record) :
    confirmed check_d6fcc620bbf9_7 e = true ↔ e.sameCase = true ∧
      e.scope check_d6fcc620bbf9_7.bodies check_d6fcc620bbf9_7.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_d6fcc620bbf9_7 e a = true :=
  confirmed_iff check_d6fcc620bbf9_7 e
example : tests check_d6fcc620bbf9_7 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第五条（节选）　县级以上人民政府发展改革、工业和信息化、公安、财政、自然资源、住房城乡建设、交通运输、水利、农业农村、文化和旅游、卫生健康、林业草原、市场监督管理等有关部门按照各自职责做好生态环境保护监督管理工作。
按分工核对各方职责与具体任务
-/
def check_d11045ed66cf_5 : Rule :=
  ⟨"县级以上人民政府发展改革、工业和信息化、公安、财政、自然资源、住房城乡建设、交通运输、水利、农业农村、文化和旅游、卫生健康、林业草原、市场监督管理等有关部门", "按照各自职责", "做好生态环境保护监督管理工作", .separate⟩
theorem rule_d11045ed66cf_5 (e : Record) :
    confirmed check_d11045ed66cf_5 e = true ↔ e.sameCase = true ∧
      e.scope check_d11045ed66cf_5.bodies check_d11045ed66cf_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_d11045ed66cf_5 e a = true :=
  confirmed_iff check_d11045ed66cf_5 e
example : tests check_d11045ed66cf_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
