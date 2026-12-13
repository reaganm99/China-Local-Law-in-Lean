import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
原文节选
第三十五条（节选）　违反本条例第十六条第二款规定，由交通运输主管部门、海事管理机构按照职责分工责令停止运营、限期整改。
同版引款前件
-/
def check_2b5c4e9dd3b9_35 : Rule :=
  ⟨⟨"2b5c4e9dd3b9", 16, 2, 0⟩, "由交通运输主管部门、海事管理机构按照职责分工责令停止运营、限期整改"⟩
theorem rule_2b5c4e9dd3b9_35 (e : Evidence) :
    review check_2b5c4e9dd3b9_35 e = .triggerMatched ↔
      e.basis = check_2b5c4e9dd3b9_35.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_2b5c4e9dd3b9_35.remainder = .yes :=
  trigger_iff check_2b5c4e9dd3b9_35 e
example : tests check_2b5c4e9dd3b9_35 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
