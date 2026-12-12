import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文节选
第二十四条（节选）　因不可抗力导致历史建筑灭失、损毁，或者因法定事由需要对保护名录进行调整的，由市、县人民政府住房城乡建设主管部门会同同级文物主管部门提出意见，按照法定程序报本级人民政府批准予以调整，并向社会公布。
会同分工核对
-/
def check_453af2a7422d_24 : Rule := ⟨"因不可抗力导致历史建筑灭失、损毁，或者因法定事由需要对保护名录进行调整的，", "市、县人民政府住房城乡建设主管部门", .assignment, .joint, "同级文物主管部门", "提出意见，按照法定程序报本级人民政府批准予以调整，并向社会公布"⟩
theorem rule_453af2a7422d_24 (e : Evidence) :
    review check_453af2a7422d_24 e = outcome .assignment (e check_453af2a7422d_24).performed ∧
      outcome .assignment (e check_453af2a7422d_24).performed ≠ .pending ↔
    corresponds check_453af2a7422d_24 e ∧ outcome .assignment (e check_453af2a7422d_24).performed ≠ .pending :=
  review_iff check_453af2a7422d_24 e
example : tests check_453af2a7422d_24 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
