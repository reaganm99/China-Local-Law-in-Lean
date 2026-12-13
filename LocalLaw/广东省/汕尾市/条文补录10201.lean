import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文节选
第四十五条（节选）　违反本条例第二十六条规定，未经批准在电力线路保护区域内或周围施工、作业等危及电力设施安全及电网运行的，由电力行政主管部门责令停止作业、恢复原状并赔偿损失。
同版引条前件
-/
def check_0a0db946e73b_45 : Rule :=
  ⟨⟨"0a0db946e73b", 26, 0, 0⟩, "未经批准在电力线路保护区域内或周围施工、作业等危及电力设施安全及电网运行的，由电力行政主管部门责令停止作业、恢复原状并赔偿损失"⟩
theorem rule_0a0db946e73b_45 (e : Evidence) :
    review check_0a0db946e73b_45 e = .triggerMatched ↔
      e.basis = check_0a0db946e73b_45.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_0a0db946e73b_45.remainder = .yes :=
  trigger_iff check_0a0db946e73b_45 e
example : tests check_0a0db946e73b_45 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
