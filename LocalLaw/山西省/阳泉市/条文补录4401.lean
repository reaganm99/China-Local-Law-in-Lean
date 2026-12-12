import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第十六条（节选）　市人民政府生态环境主管部门、规划和自然资源主管部门应当会同能源主管部门，对全市煤矸石山自燃状况制订科学有效的勘查措施和评估制度。
会同办理义务核对
-/
def check_e7df511470a1_16 : Rule := ⟨"", "市人民政府生态环境主管部门、规划和自然资源主管部门", .duty, .joint, "能源主管部门", "对全市煤矸石山自燃状况制订科学有效的勘查措施和评估制度"⟩
theorem rule_e7df511470a1_16 (e : Evidence) :
    review check_e7df511470a1_16 e = outcome .duty (e check_e7df511470a1_16).performed ∧
      outcome .duty (e check_e7df511470a1_16).performed ≠ .pending ↔
    corresponds check_e7df511470a1_16 e ∧ outcome .duty (e check_e7df511470a1_16).performed ≠ .pending :=
  review_iff check_e7df511470a1_16 e
example : tests check_e7df511470a1_16 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
