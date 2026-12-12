import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第十九条（节选）　立法规划和年度立法计划在实施过程中需要调整的，由市人民代表大会常务委员会法制工作委员会会同有关机构进行研究，提出意见，提交主任会议决定。
会同分工核对
-/
def check_5da7cfe53458_19 : Rule := ⟨"立法规划和年度立法计划在实施过程中需要调整的，", "市人民代表大会常务委员会法制工作委员会", .assignment, .joint, "有关机构", "进行研究，提出意见，提交主任会议决定"⟩
theorem rule_5da7cfe53458_19 (e : Evidence) :
    review check_5da7cfe53458_19 e = outcome .assignment (e check_5da7cfe53458_19).performed ∧
      outcome .assignment (e check_5da7cfe53458_19).performed ≠ .pending ↔
    corresponds check_5da7cfe53458_19 e ∧ outcome .assignment (e check_5da7cfe53458_19).performed ≠ .pending :=
  review_iff check_5da7cfe53458_19 e
example : tests check_5da7cfe53458_19 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
