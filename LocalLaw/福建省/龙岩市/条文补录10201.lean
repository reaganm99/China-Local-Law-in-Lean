import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第四十五条（节选）　违反本条例第三十五条规定，侵占、损坏物业管理区域内绿地的，依照《福建省物业管理条例》第八十三条处罚。
同版引条前件
-/
def check_27b322dc3cb1_45 : Rule :=
  ⟨⟨"27b322dc3cb1", 35, 0, 0⟩, "侵占、损坏物业管理区域内绿地的，依照《福建省物业管理条例》第八十三条处罚"⟩
theorem rule_27b322dc3cb1_45 (e : Evidence) :
    review check_27b322dc3cb1_45 e = .triggerMatched ↔
      e.basis = check_27b322dc3cb1_45.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_27b322dc3cb1_45.remainder = .yes :=
  trigger_iff check_27b322dc3cb1_45 e
example : tests check_27b322dc3cb1_45 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
