import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第五十一条（节选）　违反本条例第十一条第一款规定，
同一地方版本的明示违款条件
-/
def check_7a974c3dd5b4_51 : Rule :=
  ⟨⟨"7a974c3dd5b4", 11, 1, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_7a974c3dd5b4_51 (e : Evidence) :
    review check_7a974c3dd5b4_51 e = .triggerMatched ↔
      e.basis = check_7a974c3dd5b4_51.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_7a974c3dd5b4_51.remainder = .yes :=
  trigger_iff check_7a974c3dd5b4_51 e
example : tests check_7a974c3dd5b4_51 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第五十条（节选）　违反本条例第二十四条规定，
同一地方版本的明示违条条件
-/
def check_763c0c26e42b_50 : Rule :=
  ⟨⟨"763c0c26e42b", 24, 0, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_763c0c26e42b_50 (e : Evidence) :
    review check_763c0c26e42b_50 e = .triggerMatched ↔
      e.basis = check_763c0c26e42b_50.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_763c0c26e42b_50.remainder = .yes :=
  trigger_iff check_763c0c26e42b_50 e
example : tests check_763c0c26e42b_50 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
