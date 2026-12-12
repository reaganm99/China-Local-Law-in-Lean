import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《三亚市历史文化名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4
原文节选
第十三条（节选）　具有特定历史风貌或者地方特色的骑楼街区、建筑群等，应当由市自然资源和规划主管部门会同市旅游文化主管部门组织有关部门、专家进行论证，提出审查意见，报市人民政府审定后向省人民政府申报历史文化街区。
会同办理义务核对
-/
def check_f3a2a7d50f39_13 : Rule := ⟨"具有特定历史风貌或者地方特色的骑楼街区、建筑群等，", "市自然资源和规划主管部门", .duty, .joint, "市旅游文化主管部门", "组织有关部门、专家进行论证，提出审查意见，报市人民政府审定后向省人民政府申报历史文化街区"⟩
theorem rule_f3a2a7d50f39_13 (e : Evidence) :
    review check_f3a2a7d50f39_13 e = outcome .duty (e check_f3a2a7d50f39_13).performed ∧
      outcome .duty (e check_f3a2a7d50f39_13).performed ≠ .pending ↔
    corresponds check_f3a2a7d50f39_13 e ∧ outcome .duty (e check_f3a2a7d50f39_13).performed ≠ .pending :=
  review_iff check_f3a2a7d50f39_13 e
example : tests check_f3a2a7d50f39_13 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
