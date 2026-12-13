import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文节选
第五条（节选）　县级以上人民政府发展改革、公安、司法行政、财政、农业农村、市场监督管理、国有资产监督管理等部门，按照各自职责，做好地方金融相关工作。
按分工核对各方职责与具体任务
-/
def check_4f44de9d7fdf_5 : Rule :=
  ⟨"县级以上人民政府发展改革、公安、司法行政、财政、农业农村、市场监督管理、国有资产监督管理等部门", "，按照各自职责，", "做好地方金融相关工作", .separate⟩
theorem rule_4f44de9d7fdf_5 (e : Record) :
    confirmed check_4f44de9d7fdf_5 e = true ↔ e.sameCase = true ∧
      e.scope check_4f44de9d7fdf_5.bodies check_4f44de9d7fdf_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_4f44de9d7fdf_5 e a = true :=
  confirmed_iff check_4f44de9d7fdf_5 e
example : tests check_4f44de9d7fdf_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第五条（节选）　发展改革、经济和信息化、公安、财政、自然资源、住房和城乡建设、交通运输、水行政、农业农村、文化和旅游、卫生健康、市场监督管理等主管部门在各自的职责范围内，负责汉江流域水环境保护的监督管理工作。
按分工核对各方职责与具体任务
-/
def check_c678db679fa1_5 : Rule :=
  ⟨"发展改革、经济和信息化、公安、财政、自然资源、住房和城乡建设、交通运输、水行政、农业农村、文化和旅游、卫生健康、市场监督管理等主管部门", "在各自的职责范围内，", "负责汉江流域水环境保护的监督管理工作", .separate⟩
theorem rule_c678db679fa1_5 (e : Record) :
    confirmed check_c678db679fa1_5 e = true ↔ e.sameCase = true ∧
      e.scope check_c678db679fa1_5.bodies check_c678db679fa1_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_c678db679fa1_5 e a = true :=
  confirmed_iff check_c678db679fa1_5 e
example : tests check_c678db679fa1_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第七条（节选）　发展改革、经济和信息化、科技、公安、自然资源、住房和城乡建设、交通运输、水行政、农业农村、文化和旅游、卫生健康、市场监督管理等有关主管部门在各自的职责范围内，负责本行政区域内清江流域水生态环境保护的监督管理工作。
按分工核对各方职责与具体任务
-/
def check_c29499afb362_7 : Rule :=
  ⟨"发展改革、经济和信息化、科技、公安、自然资源、住房和城乡建设、交通运输、水行政、农业农村、文化和旅游、卫生健康、市场监督管理等有关主管部门", "在各自的职责范围内，", "负责本行政区域内清江流域水生态环境保护的监督管理工作", .separate⟩
theorem rule_c29499afb362_7 (e : Record) :
    confirmed check_c29499afb362_7 e = true ↔ e.sameCase = true ∧
      e.scope check_c29499afb362_7.bodies check_c29499afb362_7.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_c29499afb362_7 e a = true :=
  confirmed_iff check_c29499afb362_7 e
example : tests check_c29499afb362_7 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《湖北省石家河遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c7ea896715d
原文节选
第六条（节选）　省和天门市发展改革、教育、公安、财政、自然资源、生态环境、住房城乡建设、水行政、农业农村、文化和旅游、应急管理、市场监管、知识产权、档案等部门和单位在各自职责范围内，做好石家河遗址保护相关工作。
按分工核对各方职责与具体任务
-/
def check_a11a0060db5d_6 : Rule :=
  ⟨"省和天门市发展改革、教育、公安、财政、自然资源、生态环境、住房城乡建设、水行政、农业农村、文化和旅游、应急管理、市场监管、知识产权、档案等部门和单位", "在各自职责范围内，", "做好石家河遗址保护相关工作", .separate⟩
theorem rule_a11a0060db5d_6 (e : Record) :
    confirmed check_a11a0060db5d_6 e = true ↔ e.sameCase = true ∧
      e.scope check_a11a0060db5d_6.bodies check_a11a0060db5d_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_a11a0060db5d_6 e a = true :=
  confirmed_iff check_a11a0060db5d_6 e
example : tests check_a11a0060db5d_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
