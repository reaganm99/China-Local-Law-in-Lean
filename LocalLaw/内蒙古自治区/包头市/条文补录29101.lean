import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第五十三条（节选）　违反本条例第二十五条规定，
同一地方版本的明示违条条件
-/
def check_99d6c6655cee_53 : Rule :=
  ⟨⟨"99d6c6655cee", 25, 0, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_99d6c6655cee_53 (e : Evidence) :
    review check_99d6c6655cee_53 e = .triggerMatched ↔
      e.basis = check_99d6c6655cee_53.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_99d6c6655cee_53.remainder = .yes :=
  trigger_iff check_99d6c6655cee_53 e
example : tests check_99d6c6655cee_53 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
