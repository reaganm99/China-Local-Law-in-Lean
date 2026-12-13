import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文节选
第四十三条（节选）　违反本条例第二十七条第一款规定，
同一地方版本的明示违款条件
-/
def check_5109e43796b2_43 : Rule :=
  ⟨⟨"5109e43796b2", 27, 1, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_5109e43796b2_43 (e : Evidence) :
    review check_5109e43796b2_43 e = .triggerMatched ↔
      e.basis = check_5109e43796b2_43.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_5109e43796b2_43.remainder = .yes :=
  trigger_iff check_5109e43796b2_43 e
example : tests check_5109e43796b2_43 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
