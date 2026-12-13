import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《江门市新会陈皮保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4dd99a81d8e
原文节选
第三十二条（节选）　违反本条例第九条第二款规定，随意倾倒、丢弃新会柑肉，造成环境污染，或者影响环境卫生的，由生态环境或者城市管理和综合执法等主管部门依法追究法律责任。
同版引款前件
-/
def check_ff05701a1763_32 : Rule :=
  ⟨⟨"ff05701a1763", 9, 2, 0⟩, "随意倾倒、丢弃新会柑肉，造成环境污染，或者影响环境卫生的，由生态环境或者城市管理和综合执法等主管部门依法追究法律责任"⟩
theorem rule_ff05701a1763_32 (e : Evidence) :
    review check_ff05701a1763_32 e = .triggerMatched ↔
      e.basis = check_ff05701a1763_32.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_ff05701a1763_32.remainder = .yes :=
  trigger_iff check_ff05701a1763_32 e
example : tests check_ff05701a1763_32 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
