import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《衡阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9615fcdd4495
原文节选
第十九条（节选）　历史建筑的保护责任人负责历史建筑的维护和修缮，根据保护需要提出维护、修缮设计方案，由市、县（市、区）人民政府住房和城乡建设主管部门会同自然资源、文化文物主管部门审定后进行维护、修缮。
会同分工核对
-/
def check_691de0cbc7a1_19 : Rule := ⟨"历史建筑的保护责任人负责历史建筑的维护和修缮，根据保护需要提出维护、修缮设计方案，", "市、县（市、区）人民政府住房和城乡建设主管部门", .assignment, .joint, "自然资源、文化文物主管部门", "审定后进行维护、修缮"⟩
theorem rule_691de0cbc7a1_19 (e : Evidence) :
    review check_691de0cbc7a1_19 e = outcome .assignment (e check_691de0cbc7a1_19).performed ∧
      outcome .assignment (e check_691de0cbc7a1_19).performed ≠ .pending ↔
    corresponds check_691de0cbc7a1_19 e ∧ outcome .assignment (e check_691de0cbc7a1_19).performed ≠ .pending :=
  review_iff check_691de0cbc7a1_19 e
example : tests check_691de0cbc7a1_19 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
