import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《广州市地名管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b82a59f7b0106
原文节选
第二十五条（节选）　违反本规定第十八条规定，移动、刻画、涂改、玷污、遮挡或者损坏地名标志，在地名标志上张贴或者悬挂物品，或者擅自设置地名标志的,由民政部门依照《广东省地名管理条例》的有关规定予以处罚。
同版引条前件
-/
def check_0bddd17f4d7f_25 : Rule :=
  ⟨⟨"0bddd17f4d7f", 18, 0, 0⟩, "移动、刻画、涂改、玷污、遮挡或者损坏地名标志，在地名标志上张贴或者悬挂物品，或者擅自设置地名标志的,由民政部门依照《广东省地名管理条例》的有关规定予以处罚"⟩
theorem rule_0bddd17f4d7f_25 (e : Evidence) :
    review check_0bddd17f4d7f_25 e = .triggerMatched ↔
      e.basis = check_0bddd17f4d7f_25.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_0bddd17f4d7f_25.remainder = .yes :=
  trigger_iff check_0bddd17f4d7f_25 e
example : tests check_0bddd17f4d7f_25 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
