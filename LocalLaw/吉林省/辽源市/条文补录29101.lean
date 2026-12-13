import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第四十条（节选）　违反本条例第十八条第一款规定，
同一地方版本的明示违款条件
-/
def check_84ac870ae1df_40 : Rule :=
  ⟨⟨"84ac870ae1df", 18, 1, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_84ac870ae1df_40 (e : Evidence) :
    review check_84ac870ae1df_40 e = .triggerMatched ↔
      e.basis = check_84ac870ae1df_40.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_84ac870ae1df_40.remainder = .yes :=
  trigger_iff check_84ac870ae1df_40 e
example : tests check_84ac870ae1df_40 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
