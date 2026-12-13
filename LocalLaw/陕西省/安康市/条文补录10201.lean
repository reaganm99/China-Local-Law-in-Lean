import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第三十三条（节选）　违反本条例第二十条规定的，由有关部门依法给予处罚、处理。
同版引条前件
-/
def check_279066df337a_33 : Rule :=
  ⟨⟨"279066df337a", 20, 0, 0⟩, "由有关部门依法给予处罚、处理"⟩
theorem rule_279066df337a_33 (e : Evidence) :
    review check_279066df337a_33 e = .triggerMatched ↔
      e.basis = check_279066df337a_33.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_279066df337a_33.remainder = .yes :=
  trigger_iff check_279066df337a_33 e
example : tests check_279066df337a_33 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
