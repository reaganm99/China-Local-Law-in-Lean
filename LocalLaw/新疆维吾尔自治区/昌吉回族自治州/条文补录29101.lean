import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第四十四条（节选）　违反本条例第三十五条第（二）项规定的，
同一地方版本的明示违项条件
-/
def check_9c2b5acbd204_44 : Rule :=
  ⟨⟨"9c2b5acbd204", 35, 0, 2⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_9c2b5acbd204_44 (e : Evidence) :
    review check_9c2b5acbd204_44 e = .triggerMatched ↔
      e.basis = check_9c2b5acbd204_44.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_9c2b5acbd204_44.remainder = .yes :=
  trigger_iff check_9c2b5acbd204_44 e
example : tests check_9c2b5acbd204_44 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
