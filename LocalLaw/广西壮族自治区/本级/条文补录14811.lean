import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第三十条（节选）　违反本条例第十三条规定，误报或者夸大海上险情未及时消除影响的，由此发生的海上搜寻救助费用由当事人承担。
同版引条前件
-/
def check_2042e8c3318b_30 : Rule :=
  ⟨⟨"2042e8c3318b", 13, 0, 0⟩, "误报或者夸大海上险情未及时消除影响的，由此发生的海上搜寻救助费用由当事人承担"⟩
theorem rule_2042e8c3318b_30 (e : Evidence) :
    review check_2042e8c3318b_30 e = .triggerMatched ↔
      e.basis = check_2042e8c3318b_30.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_2042e8c3318b_30.remainder = .yes :=
  trigger_iff check_2042e8c3318b_30 e
example : tests check_2042e8c3318b_30 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
