import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第四十九条（节选）　违反本办法第十七条规定，
同一地方版本的明示违条条件
-/
def check_b5d1a5ca8b9e_49 : Rule :=
  ⟨⟨"b5d1a5ca8b9e", 17, 0, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_b5d1a5ca8b9e_49 (e : Evidence) :
    review check_b5d1a5ca8b9e_49 e = .triggerMatched ↔
      e.basis = check_b5d1a5ca8b9e_49.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_b5d1a5ca8b9e_49.remainder = .yes :=
  trigger_iff check_b5d1a5ca8b9e_49 e
example : tests check_b5d1a5ca8b9e_49 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
