import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第四条（节选）　市、县级发展改革、规划和自然资源、财政、公安、城市管理行政执法等部门按照职责分工共同做好房屋征收与补偿工作。
按分工核对职责与协同记录
-/
def check_8504fb5c92d5_4 : Rule :=
  ⟨"市、县级发展改革、规划和自然资源、财政、公安、城市管理行政执法等部门", "按照职责分工", "共同做好房屋征收与补偿工作", .coordinated⟩
theorem rule_8504fb5c92d5_4 (e : Record) :
    confirmed check_8504fb5c92d5_4 e = true ↔ e.sameCase = true ∧
      e.scope check_8504fb5c92d5_4.bodies check_8504fb5c92d5_4.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_8504fb5c92d5_4 e a = true :=
  confirmed_iff check_8504fb5c92d5_4 e
example : tests check_8504fb5c92d5_4 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

end LocalLaw.Supplement
