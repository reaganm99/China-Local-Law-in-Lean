import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《本溪市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301759756dc0e67a8
原文节选
第二十六条（节选）　违反本条例第十六条规定，未经电力管理部门批准或同意，未采取安全措施，擅自从事施工作业的，由电力管理部门责令停止作业、恢复原状并赔偿损失。
同版引条前件
-/
def check_fd4160b97f50_26 : Rule :=
  ⟨⟨"fd4160b97f50", 16, 0, 0⟩, "未经电力管理部门批准或同意，未采取安全措施，擅自从事施工作业的，由电力管理部门责令停止作业、恢复原状并赔偿损失"⟩
theorem rule_fd4160b97f50_26 (e : Evidence) :
    review check_fd4160b97f50_26 e = .triggerMatched ↔
      e.basis = check_fd4160b97f50_26.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_fd4160b97f50_26.remainder = .yes :=
  trigger_iff check_fd4160b97f50_26 e
example : tests check_fd4160b97f50_26 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《本溪市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f56bf76d2
原文节选
第二十七条（节选）　违反本条例第九条规定，未经财政非税收入管理机构委托收取非税收入款项的，由财政部门没收违法所得，并处以违法所得1－3倍的罚款。
同版引条前件
-/
def check_2626df5d829c_27 : Rule :=
  ⟨⟨"2626df5d829c", 9, 0, 0⟩, "未经财政非税收入管理机构委托收取非税收入款项的，由财政部门没收违法所得，并处以违法所得1－3倍的罚款"⟩
theorem rule_2626df5d829c_27 (e : Evidence) :
    review check_2626df5d829c_27 e = .triggerMatched ↔
      e.basis = check_2626df5d829c_27.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_2626df5d829c_27.remainder = .yes :=
  trigger_iff check_2626df5d829c_27 e
example : tests check_2626df5d829c_27 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
