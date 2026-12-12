import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文节选
第六条（节选）　市、县（市）教育行政部门应当会同本级规划和自然资源部门，组织编制中小学校、幼儿园布局专项规划。
会同办理义务核对
-/
def check_0515e26b9ec8_6 : Rule := ⟨"", "市、县（市）教育行政部门", .duty, .joint, "本级规划和自然资源部门", "组织编制中小学校、幼儿园布局专项规划"⟩
theorem rule_0515e26b9ec8_6 (e : Evidence) :
    review check_0515e26b9ec8_6 e = outcome .duty (e check_0515e26b9ec8_6).performed ∧
      outcome .duty (e check_0515e26b9ec8_6).performed ≠ .pending ↔
    corresponds check_0515e26b9ec8_6 e ∧ outcome .duty (e check_0515e26b9ec8_6).performed ≠ .pending :=
  review_iff check_0515e26b9ec8_6 e
example : tests check_0515e26b9ec8_6 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文节选
第十四条（节选）　中小学校、幼儿园合并、分立、置换、搬迁等需要对用地进行调整的，由规划和自然资源部门会同教育、发展和改革、财政等有关部门提出方案，按照规定程序报批后实施。
会同分工核对
-/
def check_0515e26b9ec8_14 : Rule := ⟨"中小学校、幼儿园合并、分立、置换、搬迁等需要对用地进行调整的，", "规划和自然资源部门", .assignment, .joint, "教育、发展和改革、财政等有关部门", "提出方案，按照规定程序报批后实施"⟩
theorem rule_0515e26b9ec8_14 (e : Evidence) :
    review check_0515e26b9ec8_14 e = outcome .assignment (e check_0515e26b9ec8_14).performed ∧
      outcome .assignment (e check_0515e26b9ec8_14).performed ≠ .pending ↔
    corresponds check_0515e26b9ec8_14 e ∧ outcome .assignment (e check_0515e26b9ec8_14).performed ≠ .pending :=
  review_iff check_0515e26b9ec8_14 e
example : tests check_0515e26b9ec8_14 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
