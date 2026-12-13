import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第六十六条（节选）　违反本条例第三十四条第二款规定，
同一地方版本的明示违款条件
-/
def check_662daf1c56b6_66 : Rule :=
  ⟨⟨"662daf1c56b6", 34, 2, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_662daf1c56b6_66 (e : Evidence) :
    review check_662daf1c56b6_66 e = .triggerMatched ↔
      e.basis = check_662daf1c56b6_66.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_662daf1c56b6_66.remainder = .yes :=
  trigger_iff check_662daf1c56b6_66 e
example : tests check_662daf1c56b6_66 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第六十五条（节选）　违反本条例第八条第一款规定，
同一地方版本的明示违款条件
-/
def check_38af5d638033_65 : Rule :=
  ⟨⟨"38af5d638033", 8, 1, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_38af5d638033_65 (e : Evidence) :
    review check_38af5d638033_65 e = .triggerMatched ↔
      e.basis = check_38af5d638033_65.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_38af5d638033_65.remainder = .yes :=
  trigger_iff check_38af5d638033_65 e
example : tests check_38af5d638033_65 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
