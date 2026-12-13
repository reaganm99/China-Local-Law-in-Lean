import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文节选
第三十二条（节选）　违反本条例第九条第三项规定，
同一地方版本的明示违项条件
-/
def check_d2a646298fb4_32 : Rule :=
  ⟨⟨"d2a646298fb4", 9, 0, 3⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_d2a646298fb4_32 (e : Evidence) :
    review check_d2a646298fb4_32 e = .triggerMatched ↔
      e.basis = check_d2a646298fb4_32.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_d2a646298fb4_32.remainder = .yes :=
  trigger_iff check_d2a646298fb4_32 e
example : tests check_d2a646298fb4_32 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
