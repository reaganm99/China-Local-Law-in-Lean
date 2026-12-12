import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第十一条（节选）　发展改革、经济和信息化主管部门应当会同相关部门，严格执行国家综合性产业政策目录，淘汰严重污染大气环境的工艺、设备和产品。
会同办理义务核对
-/
def check_5ab7482024a3_11 : Rule := ⟨"", "发展改革、经济和信息化主管部门", .duty, .joint, "相关部门", "严格执行国家综合性产业政策目录，淘汰严重污染大气环境的工艺、设备和产品"⟩
theorem rule_5ab7482024a3_11 (e : Evidence) :
    review check_5ab7482024a3_11 e = outcome .duty (e check_5ab7482024a3_11).performed ∧
      outcome .duty (e check_5ab7482024a3_11).performed ≠ .pending ↔
    corresponds check_5ab7482024a3_11 e ∧ outcome .duty (e check_5ab7482024a3_11).performed ≠ .pending :=
  review_iff check_5ab7482024a3_11 e
example : tests check_5ab7482024a3_11 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
