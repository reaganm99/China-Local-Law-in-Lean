import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
原文节选
第七条（节选）　县级以上人民政府其他有关部门按照各自职责，做好普及高中阶段教育相关工作。
按分工核对各方职责与具体任务
-/
def check_b0c8c12349de_7 : Rule :=
  ⟨"县级以上人民政府其他有关部门", "按照各自职责，", "做好普及高中阶段教育相关工作", .separate⟩
theorem rule_b0c8c12349de_7 (e : Record) :
    confirmed check_b0c8c12349de_7 e = true ↔ e.sameCase = true ∧
      e.scope check_b0c8c12349de_7.bodies check_b0c8c12349de_7.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_b0c8c12349de_7 e a = true :=
  confirmed_iff check_b0c8c12349de_7 e
example : tests check_b0c8c12349de_7 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第六条（节选）　县级以上人民政府其他有关部门按照职责分工，负责本行政区域内水资源开发、利用、节约和保护的有关工作。
按分工核对各方职责与具体任务
-/
def check_c4b4ccb13a8e_6 : Rule :=
  ⟨"县级以上人民政府其他有关部门", "按照职责分工，", "负责本行政区域内水资源开发、利用、节约和保护的有关工作", .separate⟩
theorem rule_c4b4ccb13a8e_6 (e : Record) :
    confirmed check_c4b4ccb13a8e_6 e = true ↔ e.sameCase = true ∧
      e.scope check_c4b4ccb13a8e_6.bodies check_c4b4ccb13a8e_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_c4b4ccb13a8e_6 e a = true :=
  confirmed_iff check_c4b4ccb13a8e_6 e
example : tests check_c4b4ccb13a8e_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
