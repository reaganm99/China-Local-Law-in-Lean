import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第三十八条（节选）　人力资源和社会保障行政部门应当会同相关行业主管部门，指导监督职业技能评价机构严格在备案范围内按照规定程序和要求开展评价。
会同办理义务核对
-/
def check_b867e2a67988_38 : Rule := ⟨"", "人力资源和社会保障行政部门", .duty, .joint, "相关行业主管部门", "指导监督职业技能评价机构严格在备案范围内按照规定程序和要求开展评价"⟩
theorem rule_b867e2a67988_38 (e : Evidence) :
    review check_b867e2a67988_38 e = outcome .duty (e check_b867e2a67988_38).performed ∧
      outcome .duty (e check_b867e2a67988_38).performed ≠ .pending ↔
    corresponds check_b867e2a67988_38 e ∧ outcome .duty (e check_b867e2a67988_38).performed ≠ .pending :=
  review_iff check_b867e2a67988_38 e
example : tests check_b867e2a67988_38 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
