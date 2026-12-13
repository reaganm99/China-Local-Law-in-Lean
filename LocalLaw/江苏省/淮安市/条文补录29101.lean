import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第四十一条（节选）　违反本条例第二十九条第一款规定，
同一地方版本的明示违款条件
-/
def check_519bd1f33e7f_41 : Rule :=
  ⟨⟨"519bd1f33e7f", 29, 1, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_519bd1f33e7f_41 (e : Evidence) :
    review check_519bd1f33e7f_41 e = .triggerMatched ↔
      e.basis = check_519bd1f33e7f_41.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_519bd1f33e7f_41.remainder = .yes :=
  trigger_iff check_519bd1f33e7f_41 e
example : tests check_519bd1f33e7f_41 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
