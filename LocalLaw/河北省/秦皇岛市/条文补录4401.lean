import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文节选
第十五条（节选）　海水浴场建设完成后，由县、区人民政府海水浴场主管部门会同有关部门按照规划设计方案、建设方案和海水浴场标准进行验收。
会同分工核对
-/
def check_89e5066661fc_15 : Rule := ⟨"海水浴场建设完成后，", "县、区人民政府海水浴场主管部门", .assignment, .joint, "有关部门", "按照规划设计方案、建设方案和海水浴场标准进行验收"⟩
theorem rule_89e5066661fc_15 (e : Evidence) :
    review check_89e5066661fc_15 e = outcome .assignment (e check_89e5066661fc_15).performed ∧
      outcome .assignment (e check_89e5066661fc_15).performed ≠ .pending ↔
    corresponds check_89e5066661fc_15 e ∧ outcome .assignment (e check_89e5066661fc_15).performed ≠ .pending :=
  review_iff check_89e5066661fc_15 e
example : tests check_89e5066661fc_15 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
