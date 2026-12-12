import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《淮北市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9
原文节选
第二十七条（节选）　市、县（区）人民政府科学技术行政部门应当会同财政部门，按照职责加强财政性科技资金绩效管理，提高资金配置效率和使用效益。
会同办理义务核对
-/
def check_d14acd4ec34f_27 : Rule := ⟨"", "市、县（区）人民政府科学技术行政部门", .duty, .joint, "财政部门", "按照职责加强财政性科技资金绩效管理，提高资金配置效率和使用效益"⟩
theorem rule_d14acd4ec34f_27 (e : Evidence) :
    review check_d14acd4ec34f_27 e = outcome .duty (e check_d14acd4ec34f_27).performed ∧
      outcome .duty (e check_d14acd4ec34f_27).performed ≠ .pending ↔
    corresponds check_d14acd4ec34f_27 e ∧ outcome .duty (e check_d14acd4ec34f_27).performed ≠ .pending :=
  review_iff check_d14acd4ec34f_27 e
example : tests check_d14acd4ec34f_27 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
