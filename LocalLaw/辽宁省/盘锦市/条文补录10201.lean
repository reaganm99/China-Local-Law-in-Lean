import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
原文节选
第三十四条（节选）　违反本条例第十七条第二款规定，供水企业对农村生活用水实行包费制的，责令限期改正，按照每包费一户五百元以上一千元以下的标准处以罚款。
同版引款前件
-/
def check_53638b5fc022_34 : Rule :=
  ⟨⟨"53638b5fc022", 17, 2, 0⟩, "供水企业对农村生活用水实行包费制的，责令限期改正，按照每包费一户五百元以上一千元以下的标准处以罚款"⟩
theorem rule_53638b5fc022_34 (e : Evidence) :
    review check_53638b5fc022_34 e = .triggerMatched ↔
      e.basis = check_53638b5fc022_34.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_53638b5fc022_34.remainder = .yes :=
  trigger_iff check_53638b5fc022_34 e
example : tests check_53638b5fc022_34 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
