import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第四十二条（节选）　违反本条例第二十三条规定，
同一地方版本的明示违条条件
-/
def check_d70b7ebaa6e2_42 : Rule :=
  ⟨⟨"d70b7ebaa6e2", 23, 0, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_d70b7ebaa6e2_42 (e : Evidence) :
    review check_d70b7ebaa6e2_42 e = .triggerMatched ↔
      e.basis = check_d70b7ebaa6e2_42.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_d70b7ebaa6e2_42.remainder = .yes :=
  trigger_iff check_d70b7ebaa6e2_42 e
example : tests check_d70b7ebaa6e2_42 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《吉林省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6dfb7fde1ef8
原文节选
第三十一条（节选）　违反本条例第二十六条第一款规定，
同一地方版本的明示违款条件
-/
def check_002ece5ef011_31 : Rule :=
  ⟨⟨"002ece5ef011", 26, 1, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_002ece5ef011_31 (e : Evidence) :
    review check_002ece5ef011_31 e = .triggerMatched ↔
      e.basis = check_002ece5ef011_31.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_002ece5ef011_31.remainder = .yes :=
  trigger_iff check_002ece5ef011_31 e
example : tests check_002ece5ef011_31 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第四十七条（节选）　违反本条例第二十三条规定，
同一地方版本的明示违条条件
-/
def check_72b5d14dd88c_47 : Rule :=
  ⟨⟨"72b5d14dd88c", 23, 0, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_72b5d14dd88c_47 (e : Evidence) :
    review check_72b5d14dd88c_47 e = .triggerMatched ↔
      e.basis = check_72b5d14dd88c_47.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_72b5d14dd88c_47.remainder = .yes :=
  trigger_iff check_72b5d14dd88c_47 e
example : tests check_72b5d14dd88c_47 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
