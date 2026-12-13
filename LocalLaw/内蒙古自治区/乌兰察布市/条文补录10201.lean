import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第三十八条（节选）　违反本条例第九条规定，擅自改变绿地性质、用途的，责令限期改正、恢复原状，处所占土地价值三倍罚款。
同版引条前件
-/
def check_3b4c1bf9b062_38 : Rule :=
  ⟨⟨"3b4c1bf9b062", 9, 0, 0⟩, "擅自改变绿地性质、用途的，责令限期改正、恢复原状，处所占土地价值三倍罚款"⟩
theorem rule_3b4c1bf9b062_38 (e : Evidence) :
    review check_3b4c1bf9b062_38 e = .triggerMatched ↔
      e.basis = check_3b4c1bf9b062_38.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_3b4c1bf9b062_38.remainder = .yes :=
  trigger_iff check_3b4c1bf9b062_38 e
example : tests check_3b4c1bf9b062_38 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
