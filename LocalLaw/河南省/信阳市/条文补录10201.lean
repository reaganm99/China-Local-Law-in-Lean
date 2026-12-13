import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第四十四条（节选）　违反本条例第三十四条规定，未经批准将准入清单外事项交由网格化服务管理人员办理的，由县、区人民政府予以纠正。
同版引条前件
-/
def check_dc728825f41d_44 : Rule :=
  ⟨⟨"dc728825f41d", 34, 0, 0⟩, "未经批准将准入清单外事项交由网格化服务管理人员办理的，由县、区人民政府予以纠正"⟩
theorem rule_dc728825f41d_44 (e : Evidence) :
    review check_dc728825f41d_44 e = .triggerMatched ↔
      e.basis = check_dc728825f41d_44.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_dc728825f41d_44.remainder = .yes :=
  trigger_iff check_dc728825f41d_44 e
example : tests check_dc728825f41d_44 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
