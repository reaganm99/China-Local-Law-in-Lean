import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《焦作市太极拳保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0
原文节选
第十二条（节选）　市、温县人民政府文化和旅游主管部门应当会同相关部门，指导太极拳保护单位和代表性传承人注册商标、申请专利，依法保护其知识产权。
会同办理义务核对
-/
def check_39c6edf11b33_12 : Rule := ⟨"", "市、温县人民政府文化和旅游主管部门", .duty, .joint, "相关部门", "指导太极拳保护单位和代表性传承人注册商标、申请专利，依法保护其知识产权"⟩
theorem rule_39c6edf11b33_12 (e : Evidence) :
    review check_39c6edf11b33_12 e = outcome .duty (e check_39c6edf11b33_12).performed ∧
      outcome .duty (e check_39c6edf11b33_12).performed ≠ .pending ↔
    corresponds check_39c6edf11b33_12 e ∧ outcome .duty (e check_39c6edf11b33_12).performed ≠ .pending :=
  review_iff check_39c6edf11b33_12 e
example : tests check_39c6edf11b33_12 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
