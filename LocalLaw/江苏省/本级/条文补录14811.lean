import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第五条（节选）　住房城乡建设、农业农村、林业等主管部门按照各自职责分工，协同不动产登记机构做好不动产登记的相关工作。
按分工核对职责与协同记录
-/
def check_4b6702646b86_5 : Rule :=
  ⟨"住房城乡建设、农业农村、林业等主管部门", "按照各自职责分工，", "协同不动产登记机构做好不动产登记的相关工作", .coordinated⟩
theorem rule_4b6702646b86_5 (e : Record) :
    confirmed check_4b6702646b86_5 e = true ↔ e.sameCase = true ∧
      e.scope check_4b6702646b86_5.bodies check_4b6702646b86_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_4b6702646b86_5 e a = true :=
  confirmed_iff check_4b6702646b86_5 e
example : tests check_4b6702646b86_5 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第五条（节选）　县级以上地方人民政府有关部门以及工会、共青团、妇联等人民团体，应当按照各自职责，配合做好见义勇为人员奖励和保护工作。
按分工核对职责与配合记录
-/
def check_2e4bcff4c1f2_5 : Rule :=
  ⟨"县级以上地方人民政府有关部门以及工会、共青团、妇联等人民团体", "，应当按照各自职责，", "配合做好见义勇为人员奖励和保护工作", .support⟩
theorem rule_2e4bcff4c1f2_5 (e : Record) :
    confirmed check_2e4bcff4c1f2_5 e = true ↔ e.sameCase = true ∧
      e.scope check_2e4bcff4c1f2_5.bodies check_2e4bcff4c1f2_5.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_2e4bcff4c1f2_5 e a = true :=
  confirmed_iff check_2e4bcff4c1f2_5 e
example : tests check_2e4bcff4c1f2_5 =
    [true, false, false, false, false, false, false, false, true, false, true] := by rfl

end LocalLaw.Supplement
