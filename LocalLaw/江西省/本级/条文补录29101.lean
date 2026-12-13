import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第五十九条（节选）　违反本办法第十九条规定，
同一地方版本的明示违条条件
-/
def check_a0a3e8b3a550_59 : Rule :=
  ⟨⟨"a0a3e8b3a550", 19, 0, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_a0a3e8b3a550_59 (e : Evidence) :
    review check_a0a3e8b3a550_59 e = .triggerMatched ↔
      e.basis = check_a0a3e8b3a550_59.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_a0a3e8b3a550_59.remainder = .yes :=
  trigger_iff check_a0a3e8b3a550_59 e
example : tests check_a0a3e8b3a550_59 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
