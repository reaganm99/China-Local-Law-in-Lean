import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文节选
第十条（节选）　市、区（市）人民政府发展改革部门应当会同有关部门，建立完善水价形成机制，区分不同用水，实行差异化水价。
会同办理义务核对
-/
def check_6401d47f0ce9_10 : Rule := ⟨"", "市、区（市）人民政府发展改革部门", .duty, .joint, "有关部门", "建立完善水价形成机制，区分不同用水，实行差异化水价"⟩
theorem rule_6401d47f0ce9_10 (e : Evidence) :
    review check_6401d47f0ce9_10 e = outcome .duty (e check_6401d47f0ce9_10).performed ∧
      outcome .duty (e check_6401d47f0ce9_10).performed ≠ .pending ↔
    corresponds check_6401d47f0ce9_10 e ∧ outcome .duty (e check_6401d47f0ce9_10).performed ≠ .pending :=
  review_iff check_6401d47f0ce9_10 e
example : tests check_6401d47f0ce9_10 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《烟台葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7fe16a84b5b
原文节选
第十四条（节选）　市、区（市）市场监督管理部门应当会同有关部门，加强对产区内酿酒葡萄种植、原料采购、生产加工、流通等烟台葡萄酒安全全程追溯体系的监督检查。
会同办理义务核对
-/
def check_20a4169b798d_14 : Rule := ⟨"", "市、区（市）市场监督管理部门", .duty, .joint, "有关部门", "加强对产区内酿酒葡萄种植、原料采购、生产加工、流通等烟台葡萄酒安全全程追溯体系的监督检查"⟩
theorem rule_20a4169b798d_14 (e : Evidence) :
    review check_20a4169b798d_14 e = outcome .duty (e check_20a4169b798d_14).performed ∧
      outcome .duty (e check_20a4169b798d_14).performed ≠ .pending ↔
    corresponds check_20a4169b798d_14 e ∧ outcome .duty (e check_20a4169b798d_14).performed ≠ .pending :=
  review_iff check_20a4169b798d_14 e
example : tests check_20a4169b798d_14 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
