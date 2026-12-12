import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第十六条（节选）　中小学校、幼儿园合并、分立、置换、搬迁等需要对用地进行调整的，由教育行政部门会同规划、国土、发展改革、财政等有关部门提出方案，按照规定程序报批后实施。
会同分工核对
-/
def check_664e89766914_16 : Rule := ⟨"中小学校、幼儿园合并、分立、置换、搬迁等需要对用地进行调整的，", "教育行政部门", .assignment, .joint, "规划、国土、发展改革、财政等有关部门", "提出方案，按照规定程序报批后实施"⟩
theorem rule_664e89766914_16 (e : Evidence) :
    review check_664e89766914_16 e = outcome .assignment (e check_664e89766914_16).performed ∧
      outcome .assignment (e check_664e89766914_16).performed ≠ .pending ↔
    corresponds check_664e89766914_16 e ∧ outcome .assignment (e check_664e89766914_16).performed ≠ .pending :=
  review_iff check_664e89766914_16 e
example : tests check_664e89766914_16 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
