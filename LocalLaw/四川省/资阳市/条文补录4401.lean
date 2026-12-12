import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第十二条（节选）　发展改革、经济和信息化部门应当会同相关部门，严格执行国家综合性产业政策目录，淘汰落后产能。
会同办理义务核对
-/
def check_575e05332953_12 : Rule := ⟨"", "发展改革、经济和信息化部门", .duty, .joint, "相关部门", "严格执行国家综合性产业政策目录，淘汰落后产能"⟩
theorem rule_575e05332953_12 (e : Evidence) :
    review check_575e05332953_12 e = outcome .duty (e check_575e05332953_12).performed ∧
      outcome .duty (e check_575e05332953_12).performed ≠ .pending ↔
    corresponds check_575e05332953_12 e ∧ outcome .duty (e check_575e05332953_12).performed ≠ .pending :=
  review_iff check_575e05332953_12 e
example : tests check_575e05332953_12 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
