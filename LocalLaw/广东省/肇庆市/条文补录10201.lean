import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《肇庆市供电设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2c2042c0e5c
原文节选
第二十五条（节选）　违反本条例第十七条规定，未经批准或者未采取安全措施在供电设施周围或者在依法划定的电力设施保护区内进行作业，危及供电设施安全的，由电力管理部门责令停止作业、恢复原状并赔偿损失。
同版引条前件
-/
def check_0ce5bdf6fc37_25 : Rule :=
  ⟨⟨"0ce5bdf6fc37", 17, 0, 0⟩, "未经批准或者未采取安全措施在供电设施周围或者在依法划定的电力设施保护区内进行作业，危及供电设施安全的，由电力管理部门责令停止作业、恢复原状并赔偿损失"⟩
theorem rule_0ce5bdf6fc37_25 (e : Evidence) :
    review check_0ce5bdf6fc37_25 e = .triggerMatched ↔
      e.basis = check_0ce5bdf6fc37_25.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_0ce5bdf6fc37_25.remainder = .yes :=
  trigger_iff check_0ce5bdf6fc37_25 e
example : tests check_0ce5bdf6fc37_25 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
