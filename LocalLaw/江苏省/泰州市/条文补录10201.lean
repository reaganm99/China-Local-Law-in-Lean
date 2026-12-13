import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《泰州市电力保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0
原文节选
第三十六条（节选）　违反本条例第二十一条第一款规定，在电力线路保护区内进行作业，未经批准或者虽经批准但未采取安全措施危及电力设施安全的，由电力行政管理部门责令停止作业、恢复原状并赔偿损失。
同版引款前件
-/
def check_60f694c8ea35_36 : Rule :=
  ⟨⟨"60f694c8ea35", 21, 1, 0⟩, "在电力线路保护区内进行作业，未经批准或者虽经批准但未采取安全措施危及电力设施安全的，由电力行政管理部门责令停止作业、恢复原状并赔偿损失"⟩
theorem rule_60f694c8ea35_36 (e : Evidence) :
    review check_60f694c8ea35_36 e = .triggerMatched ↔
      e.basis = check_60f694c8ea35_36.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_60f694c8ea35_36.remainder = .yes :=
  trigger_iff check_60f694c8ea35_36 e
example : tests check_60f694c8ea35_36 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
