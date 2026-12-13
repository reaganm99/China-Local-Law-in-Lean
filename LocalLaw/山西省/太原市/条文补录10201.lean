import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第四十四条（节选）　违反本条例第十九条规定的，市、县（市、区）人民政府林业主管部门责令停止施工、恢复原状。
同版引条前件
-/
def check_79e935a19015_44 : Rule :=
  ⟨⟨"79e935a19015", 19, 0, 0⟩, "市、县（市、区）人民政府林业主管部门责令停止施工、恢复原状"⟩
theorem rule_79e935a19015_44 (e : Evidence) :
    review check_79e935a19015_44 e = .triggerMatched ↔
      e.basis = check_79e935a19015_44.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_79e935a19015_44.remainder = .yes :=
  trigger_iff check_79e935a19015_44 e
example : tests check_79e935a19015_44 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
