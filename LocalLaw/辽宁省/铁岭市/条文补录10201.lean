import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第七十九条（节选）　违反本条例第十七条第二款规定，物业管理区域内相关管线和设施设备验收合格后，专业经营单位未接收的，市、县（市、区）物业管理行政主管部门责令限期改正，造成业主损失的，应当依法承担赔偿责任。
同版引款前件
-/
def check_834934156f6d_79 : Rule :=
  ⟨⟨"834934156f6d", 17, 2, 0⟩, "物业管理区域内相关管线和设施设备验收合格后，专业经营单位未接收的，市、县（市、区）物业管理行政主管部门责令限期改正，造成业主损失的，应当依法承担赔偿责任"⟩
theorem rule_834934156f6d_79 (e : Evidence) :
    review check_834934156f6d_79 e = .triggerMatched ↔
      e.basis = check_834934156f6d_79.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_834934156f6d_79.remainder = .yes :=
  trigger_iff check_834934156f6d_79 e
example : tests check_834934156f6d_79 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
