import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《徐州市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336
原文节选
第七条（节选）　财政、物价、人事、规划、建设、卫生、公安、民政等部门及妇联等社会团体，按照各自职责，做好学前教育的相关管理工作。
按分工核对各方职责与具体任务
-/
def check_1c57a82d2139_7 : Rule :=
  ⟨"财政、物价、人事、规划、建设、卫生、公安、民政等部门及妇联等社会团体", "，按照各自职责，", "做好学前教育的相关管理工作", .separate⟩
theorem rule_1c57a82d2139_7 (e : Record) :
    confirmed check_1c57a82d2139_7 e = true ↔ e.sameCase = true ∧
      e.scope check_1c57a82d2139_7.bodies check_1c57a82d2139_7.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_1c57a82d2139_7 e a = true :=
  confirmed_iff check_1c57a82d2139_7 e
example : tests check_1c57a82d2139_7 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《徐州市老年教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd75711c3f
原文节选
第五条（节选）　人事、文化、体育、财政、卫生、民政、建设等部门，按照各自的职责，协同做好老年教育工作。
按分工核对职责与协同记录
-/
def check_b254fc823888_5 : Rule :=
  ⟨"人事、文化、体育、财政、卫生、民政、建设等部门", "，按照各自的职责，", "协同做好老年教育工作", .coordinated⟩
theorem rule_b254fc823888_5 (e : Record) :
    confirmed check_b254fc823888_5 e = true ↔ e.sameCase = true ∧
      e.scope check_b254fc823888_5.bodies check_b254fc823888_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_b254fc823888_5 e a = true :=
  confirmed_iff check_b254fc823888_5 e
example : tests check_b254fc823888_5 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

end LocalLaw.Supplement
