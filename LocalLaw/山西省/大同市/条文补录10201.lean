import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《大同市学校校园和周边环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0
原文节选
第三十四条（节选）　违反本条例第三十条规定的，由县级以上文化和旅游主管部门限期迁移、停业。
同版引条前件
-/
def check_ad8cd816021b_34 : Rule :=
  ⟨⟨"ad8cd816021b", 30, 0, 0⟩, "由县级以上文化和旅游主管部门限期迁移、停业"⟩
theorem rule_ad8cd816021b_34 (e : Evidence) :
    review check_ad8cd816021b_34 e = .triggerMatched ↔
      e.basis = check_ad8cd816021b_34.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_ad8cd816021b_34.remainder = .yes :=
  trigger_iff check_ad8cd816021b_34 e
example : tests check_ad8cd816021b_34 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
