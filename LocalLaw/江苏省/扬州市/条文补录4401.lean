import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第十一条（节选）　市、县（市、区）城市管理部门应当会同住房和城乡建设等有关部门，根据城乡生活垃圾分类和治理专项规划，制定生活垃圾分类收集、转运、处置设施的建设计划。
会同办理义务核对
-/
def check_de53272b50a8_11 : Rule := ⟨"", "市、县（市、区）城市管理部门", .duty, .joint, "住房和城乡建设等有关部门", "根据城乡生活垃圾分类和治理专项规划，制定生活垃圾分类收集、转运、处置设施的建设计划"⟩
theorem rule_de53272b50a8_11 (e : Evidence) :
    review check_de53272b50a8_11 e = outcome .duty (e check_de53272b50a8_11).performed ∧
      outcome .duty (e check_de53272b50a8_11).performed ≠ .pending ↔
    corresponds check_de53272b50a8_11 e ∧ outcome .duty (e check_de53272b50a8_11).performed ≠ .pending :=
  review_iff check_de53272b50a8_11 e
example : tests check_de53272b50a8_11 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
