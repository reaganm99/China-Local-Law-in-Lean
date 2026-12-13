import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《福建省沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcd4f2704b4e
原文节选
第二十八条（节选）　违反本条例第二十三条第二款规定，
同一地方版本的明示违款条件
-/
def check_dadd7591e1dd_28 : Rule :=
  ⟨⟨"dadd7591e1dd", 23, 2, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_dadd7591e1dd_28 (e : Evidence) :
    review check_dadd7591e1dd_28 e = .triggerMatched ↔
      e.basis = check_dadd7591e1dd_28.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_dadd7591e1dd_28.remainder = .yes :=
  trigger_iff check_dadd7591e1dd_28 e
example : tests check_dadd7591e1dd_28 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文节选
第三十一条（节选）　违反本条例第十四条规定，
同一地方版本的明示违条条件
-/
def check_2a297d8fe7c6_31 : Rule :=
  ⟨⟨"2a297d8fe7c6", 14, 0, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_2a297d8fe7c6_31 (e : Evidence) :
    review check_2a297d8fe7c6_31 e = .triggerMatched ↔
      e.basis = check_2a297d8fe7c6_31.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_2a297d8fe7c6_31.remainder = .yes :=
  trigger_iff check_2a297d8fe7c6_31 e
example : tests check_2a297d8fe7c6_31 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第六十九条（节选）　违反本条例第五十九条规定，
同一地方版本的明示违条条件
-/
def check_ef8e53219b83_69 : Rule :=
  ⟨⟨"ef8e53219b83", 59, 0, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_ef8e53219b83_69 (e : Evidence) :
    review check_ef8e53219b83_69 e = .triggerMatched ↔
      e.basis = check_ef8e53219b83_69.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_ef8e53219b83_69.remainder = .yes :=
  trigger_iff check_ef8e53219b83_69 e
example : tests check_ef8e53219b83_69 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《福建省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21764d2e0c4c
原文节选
第二十四条（节选）　违反本条例第七条第一款规定，
同一地方版本的明示违款条件
-/
def check_87af5dab2e76_24 : Rule :=
  ⟨⟨"87af5dab2e76", 7, 1, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_87af5dab2e76_24 (e : Evidence) :
    review check_87af5dab2e76_24 e = .triggerMatched ↔
      e.basis = check_87af5dab2e76_24.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_87af5dab2e76_24.remainder = .yes :=
  trigger_iff check_87af5dab2e76_24 e
example : tests check_87af5dab2e76_24 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
