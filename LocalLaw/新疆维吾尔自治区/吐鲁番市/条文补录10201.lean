import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《吐鲁番市葡萄干质量管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
原文节选
第二十九条（节选）　违反本条例第十条规定的，依照有关环境保护法律、法规的规定处罚，造成损害的，依法承担赔偿责任。
同版引条前件
-/
def check_c22d4a6dd07b_29 : Rule :=
  ⟨⟨"c22d4a6dd07b", 10, 0, 0⟩, "依照有关环境保护法律、法规的规定处罚，造成损害的，依法承担赔偿责任"⟩
theorem rule_c22d4a6dd07b_29 (e : Evidence) :
    review check_c22d4a6dd07b_29 e = .triggerMatched ↔
      e.basis = check_c22d4a6dd07b_29.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_c22d4a6dd07b_29.remainder = .yes :=
  trigger_iff check_c22d4a6dd07b_29 e
example : tests check_c22d4a6dd07b_29 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
