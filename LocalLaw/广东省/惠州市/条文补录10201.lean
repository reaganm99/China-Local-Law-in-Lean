import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《惠州市供电设施管理和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2691a209b6
原文节选
第二十六条（节选）　违反本条例第十四条第二款规定，未经批准进行施工作业或者未采取必要的安全措施，危及供电设施安全的，由电力行政主管部门责令停止作业、恢复原状并赔偿损失。
同版引款前件
-/
def check_8f5ab9f310b9_26 : Rule :=
  ⟨⟨"8f5ab9f310b9", 14, 2, 0⟩, "未经批准进行施工作业或者未采取必要的安全措施，危及供电设施安全的，由电力行政主管部门责令停止作业、恢复原状并赔偿损失"⟩
theorem rule_8f5ab9f310b9_26 (e : Evidence) :
    review check_8f5ab9f310b9_26 e = .triggerMatched ↔
      e.basis = check_8f5ab9f310b9_26.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_8f5ab9f310b9_26.remainder = .yes :=
  trigger_iff check_8f5ab9f310b9_26 e
example : tests check_8f5ab9f310b9_26 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
