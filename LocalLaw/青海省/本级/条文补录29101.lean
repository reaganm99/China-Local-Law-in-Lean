import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《青海省地方病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ecf344f29
原文节选
第三十六条（节选）　违反本条例第十三条规定，
同一地方版本的明示违条条件
-/
def check_1a5f89e11c3b_36 : Rule :=
  ⟨⟨"1a5f89e11c3b", 13, 0, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_1a5f89e11c3b_36 (e : Evidence) :
    review check_1a5f89e11c3b_36 e = .triggerMatched ↔
      e.basis = check_1a5f89e11c3b_36.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_1a5f89e11c3b_36.remainder = .yes :=
  trigger_iff check_1a5f89e11c3b_36 e
example : tests check_1a5f89e11c3b_36 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
