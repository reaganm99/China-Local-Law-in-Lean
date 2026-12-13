import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文节选
第三十条（节选）　违反本规定第十一条，
同一地方版本的明示违条条件
-/
def check_85a1932dad39_30 : Rule :=
  ⟨⟨"85a1932dad39", 11, 0, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_85a1932dad39_30 (e : Evidence) :
    review check_85a1932dad39_30 e = .triggerMatched ↔
      e.basis = check_85a1932dad39_30.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_85a1932dad39_30.remainder = .yes :=
  trigger_iff check_85a1932dad39_30 e
example : tests check_85a1932dad39_30 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《海南省铁路安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e1010497d3b40
原文节选
第二十五条（节选）　违反本规定第十一条规定，
同一地方版本的明示违条条件
-/
def check_bdadb3aadfc6_25 : Rule :=
  ⟨⟨"bdadb3aadfc6", 11, 0, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_bdadb3aadfc6_25 (e : Evidence) :
    review check_bdadb3aadfc6_25 e = .triggerMatched ↔
      e.basis = check_bdadb3aadfc6_25.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_bdadb3aadfc6_25.remainder = .yes :=
  trigger_iff check_bdadb3aadfc6_25 e
example : tests check_bdadb3aadfc6_25 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
