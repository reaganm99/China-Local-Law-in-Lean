import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《哈尔滨市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2c7a26c319c
原文节选
第十一条（节选）　不足一万五千人的居住区域内中小学校的设置，由市、县（市）自然资源和规划主管部门会同教育主管部门统筹研究确定。
会同分工核对
-/
def check_88fd3e1c00e3_11 : Rule := ⟨"不足一万五千人的居住区域内中小学校的设置，", "市、县（市）自然资源和规划主管部门", .assignment, .joint, "教育主管部门", "统筹研究确定"⟩
theorem rule_88fd3e1c00e3_11 (e : Evidence) :
    review check_88fd3e1c00e3_11 e = outcome .assignment (e check_88fd3e1c00e3_11).performed ∧
      outcome .assignment (e check_88fd3e1c00e3_11).performed ≠ .pending ↔
    corresponds check_88fd3e1c00e3_11 e ∧ outcome .assignment (e check_88fd3e1c00e3_11).performed ≠ .pending :=
  review_iff check_88fd3e1c00e3_11 e
example : tests check_88fd3e1c00e3_11 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文节选
第七条（节选）　市、县（市）发展和改革行政管理部门应当会同同级交通运输部门，建立和完善巡游车运价动态调整机制。
会同办理义务核对
-/
def check_cde91cab2cd8_7 : Rule := ⟨"", "市、县（市）发展和改革行政管理部门", .duty, .joint, "同级交通运输部门", "建立和完善巡游车运价动态调整机制"⟩
theorem rule_cde91cab2cd8_7 (e : Evidence) :
    review check_cde91cab2cd8_7 e = outcome .duty (e check_cde91cab2cd8_7).performed ∧
      outcome .duty (e check_cde91cab2cd8_7).performed ≠ .pending ↔
    corresponds check_cde91cab2cd8_7 e ∧ outcome .duty (e check_cde91cab2cd8_7).performed ≠ .pending :=
  review_iff check_cde91cab2cd8_7 e
example : tests check_cde91cab2cd8_7 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
