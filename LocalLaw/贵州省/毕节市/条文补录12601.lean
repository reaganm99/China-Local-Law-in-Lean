import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《毕节市体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf44313c16ec
原文节选
第五条（节选）　发展改革、教育、公安、财政、自然资源和规划、住房城乡建设等有关部门，按照各自职责做好体育设施的建设和管理工作。
按分工核对各方职责与具体任务
-/
def check_00e1b4ab477f_5 : Rule :=
  ⟨"发展改革、教育、公安、财政、自然资源和规划、住房城乡建设等有关部门", "，按照各自职责", "做好体育设施的建设和管理工作", .separate⟩
theorem rule_00e1b4ab477f_5 (e : Record) :
    confirmed check_00e1b4ab477f_5 e = true ↔ e.sameCase = true ∧
      e.scope check_00e1b4ab477f_5.bodies check_00e1b4ab477f_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_00e1b4ab477f_5 e a = true :=
  confirmed_iff check_00e1b4ab477f_5 e
example : tests check_00e1b4ab477f_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文节选
第五条（节选）　水行政、发展改革、财政、自然资源和规划、住房与城乡建设、城市管理、农业农村、林业、卫生健康、交通运输、公安、旅游、应急管理、工业与信息化等部门按照各自职责做好饮用水水源保护工作。
按分工核对各方职责与具体任务
-/
def check_c65d18a93cf7_5 : Rule :=
  ⟨"水行政、发展改革、财政、自然资源和规划、住房与城乡建设、城市管理、农业农村、林业、卫生健康、交通运输、公安、旅游、应急管理、工业与信息化等部门", "按照各自职责", "做好饮用水水源保护工作", .separate⟩
theorem rule_c65d18a93cf7_5 (e : Record) :
    confirmed check_c65d18a93cf7_5 e = true ↔ e.sameCase = true ∧
      e.scope check_c65d18a93cf7_5.bodies check_c65d18a93cf7_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_c65d18a93cf7_5 e a = true :=
  confirmed_iff check_c65d18a93cf7_5 e
example : tests check_c65d18a93cf7_5 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
