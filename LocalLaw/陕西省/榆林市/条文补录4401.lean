import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第十四条（节选）　市、县（市、区）发展和改革行政主管部门应当会同同级水行政主管部门，根据节约用水规划、用水定额以及年度可用水量，制定本行政区域的年度用水计划，对年度用水实行总量和强度控制。
会同办理义务核对
-/
def check_749cf656eb43_14 : Rule := ⟨"", "市、县（市、区）发展和改革行政主管部门", .duty, .joint, "同级水行政主管部门", "根据节约用水规划、用水定额以及年度可用水量，制定本行政区域的年度用水计划，对年度用水实行总量和强度控制"⟩
theorem rule_749cf656eb43_14 (e : Evidence) :
    review check_749cf656eb43_14 e = outcome .duty (e check_749cf656eb43_14).performed ∧
      outcome .duty (e check_749cf656eb43_14).performed ≠ .pending ↔
    corresponds check_749cf656eb43_14 e ∧ outcome .duty (e check_749cf656eb43_14).performed ≠ .pending :=
  review_iff check_749cf656eb43_14 e
example : tests check_749cf656eb43_14 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
