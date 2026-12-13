import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《金华市养犬管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f
原文节选
第二十四条（节选）　违反本规定第十条第二款规定的，由养犬主管部门没收超养犬只，每超养一只并处二千元罚款。
同版引款前件
-/
def check_4b009fa80391_24 : Rule :=
  ⟨⟨"4b009fa80391", 10, 2, 0⟩, "由养犬主管部门没收超养犬只，每超养一只并处二千元罚款"⟩
theorem rule_4b009fa80391_24 (e : Evidence) :
    review check_4b009fa80391_24 e = .triggerMatched ↔
      e.basis = check_4b009fa80391_24.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_4b009fa80391_24.remainder = .yes :=
  trigger_iff check_4b009fa80391_24 e
example : tests check_4b009fa80391_24 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
