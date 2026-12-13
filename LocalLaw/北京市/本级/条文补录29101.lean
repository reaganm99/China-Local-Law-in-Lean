import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《北京市实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e9258f106de
原文节选
第三十九条（节选）　违反本条例第三十条第一款规定，
同一地方版本的明示违款条件
-/
def check_114fb6490470_39 : Rule :=
  ⟨⟨"114fb6490470", 30, 1, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_114fb6490470_39 (e : Evidence) :
    review check_114fb6490470_39 e = .triggerMatched ↔
      e.basis = check_114fb6490470_39.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_114fb6490470_39.remainder = .yes :=
  trigger_iff check_114fb6490470_39 e
example : tests check_114fb6490470_39 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第四十四条（节选）　违反本条例第十七条第一款规定，
同一地方版本的明示违款条件
-/
def check_ea0d759128f0_44 : Rule :=
  ⟨⟨"ea0d759128f0", 17, 1, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_ea0d759128f0_44 (e : Evidence) :
    review check_ea0d759128f0_44 e = .triggerMatched ↔
      e.basis = check_ea0d759128f0_44.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_ea0d759128f0_44.remainder = .yes :=
  trigger_iff check_ea0d759128f0_44 e
example : tests check_ea0d759128f0_44 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第四十七条（节选）　违反本条例第二十四条第一款规定，
同一地方版本的明示违款条件
-/
def check_ea0d759128f0_47 : Rule :=
  ⟨⟨"ea0d759128f0", 24, 1, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_ea0d759128f0_47 (e : Evidence) :
    review check_ea0d759128f0_47 e = .triggerMatched ↔
      e.basis = check_ea0d759128f0_47.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_ea0d759128f0_47.remainder = .yes :=
  trigger_iff check_ea0d759128f0_47 e
example : tests check_ea0d759128f0_47 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
