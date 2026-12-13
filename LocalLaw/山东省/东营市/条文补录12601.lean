import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第六条（节选）　发展改革、教育、公安、民政、财政、人力资源社会保障、自然资源和规划、住房城乡建设、城市管理、农业农村、文化和旅游、卫生健康、市场监管、行政审批等有关部门以及工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织按照各自职责，做好全民健身相关工作。
按分工核对各方职责与具体任务
-/
def check_0bd4a23a317b_6 : Rule :=
  ⟨"发展改革、教育、公安、民政、财政、人力资源社会保障、自然资源和规划、住房城乡建设、城市管理、农业农村、文化和旅游、卫生健康、市场监管、行政审批等有关部门以及工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织", "按照各自职责，", "做好全民健身相关工作", .separate⟩
theorem rule_0bd4a23a317b_6 (e : Record) :
    confirmed check_0bd4a23a317b_6 e = true ↔ e.sameCase = true ∧
      e.scope check_0bd4a23a317b_6.bodies check_0bd4a23a317b_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_0bd4a23a317b_6 e a = true :=
  confirmed_iff check_0bd4a23a317b_6 e
example : tests check_0bd4a23a317b_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
