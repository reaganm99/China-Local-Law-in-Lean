import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文节选
第六条（节选）　县级以上人民政府财政、土地、城乡规划、建设、农业、林业、卫生、渔业、旅游、交通运输、公安、民政等相关部门和海事管理机构，应当按照各自职责做好饮用水水源保护相关工作。
按分工核对各方职责与具体任务
-/
def check_b5843ebd5bd0_6 : Rule :=
  ⟨"县级以上人民政府财政、土地、城乡规划、建设、农业、林业、卫生、渔业、旅游、交通运输、公安、民政等相关部门和海事管理机构", "，应当按照各自职责", "做好饮用水水源保护相关工作", .separate⟩
theorem rule_b5843ebd5bd0_6 (e : Record) :
    confirmed check_b5843ebd5bd0_6 e = true ↔ e.sameCase = true ∧
      e.scope check_b5843ebd5bd0_6.bodies check_b5843ebd5bd0_6.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_b5843ebd5bd0_6 e a = true :=
  confirmed_iff check_b5843ebd5bd0_6 e
example : tests check_b5843ebd5bd0_6 =
    [true, false, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
