import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文节选
第四十四条（节选）　违反本条例第三十六条第一款规定的，责令立即改正，并处二百元罚款。
同版引款前件
-/
def check_9205a9b4e796_44 : Rule :=
  ⟨⟨"9205a9b4e796", 36, 1, 0⟩, "责令立即改正，并处二百元罚款"⟩
theorem rule_9205a9b4e796_44 (e : Evidence) :
    review check_9205a9b4e796_44 e = .triggerMatched ↔
      e.basis = check_9205a9b4e796_44.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_9205a9b4e796_44.remainder = .yes :=
  trigger_iff check_9205a9b4e796_44 e
example : tests check_9205a9b4e796_44 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
