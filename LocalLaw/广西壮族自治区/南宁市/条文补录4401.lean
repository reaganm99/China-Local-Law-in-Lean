import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《南宁市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baef7ce59231d
原文节选
第九条（节选）　屠宰点由市农业农村行政主管部门会同市民族事务行政主管部门按照有关要求，统一规划，合理设置。
会同分工核对
-/
def check_5663b490f8fb_9 : Rule := ⟨"屠宰点", "市农业农村行政主管部门", .assignment, .joint, "市民族事务行政主管部门", "按照有关要求，统一规划，合理设置"⟩
theorem rule_5663b490f8fb_9 (e : Evidence) :
    review check_5663b490f8fb_9 e = outcome .assignment (e check_5663b490f8fb_9).performed ∧
      outcome .assignment (e check_5663b490f8fb_9).performed ≠ .pending ↔
    corresponds check_5663b490f8fb_9 e ∧ outcome .assignment (e check_5663b490f8fb_9).performed ≠ .pending :=
  review_iff check_5663b490f8fb_9 e
example : tests check_5663b490f8fb_9 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
