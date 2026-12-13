import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第七十六条（节选）　违反本办法第二十六条第一款规定的，依照《中华人民共和国产品质量法》等追究责任。
同版引款前件
-/
def check_f8d99323e4e3_76 : Rule :=
  ⟨⟨"f8d99323e4e3", 26, 1, 0⟩, "依照《中华人民共和国产品质量法》等追究责任"⟩
theorem rule_f8d99323e4e3_76 (e : Evidence) :
    review check_f8d99323e4e3_76 e = .triggerMatched ↔
      e.basis = check_f8d99323e4e3_76.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_f8d99323e4e3_76.remainder = .yes :=
  trigger_iff check_f8d99323e4e3_76 e
example : tests check_f8d99323e4e3_76 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第五十一条（节选）　违反本条例第十六条规定，未经批准或者未采取安全措施进行作业，危及电力设施安全的，由电力管理部门责令停止作业、恢复原状并赔偿损失。
同版引条前件
-/
def check_eb386d22c9e8_51 : Rule :=
  ⟨⟨"eb386d22c9e8", 16, 0, 0⟩, "未经批准或者未采取安全措施进行作业，危及电力设施安全的，由电力管理部门责令停止作业、恢复原状并赔偿损失"⟩
theorem rule_eb386d22c9e8_51 (e : Evidence) :
    review check_eb386d22c9e8_51 e = .triggerMatched ↔
      e.basis = check_eb386d22c9e8_51.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_eb386d22c9e8_51.remainder = .yes :=
  trigger_iff check_eb386d22c9e8_51 e
example : tests check_eb386d22c9e8_51 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
