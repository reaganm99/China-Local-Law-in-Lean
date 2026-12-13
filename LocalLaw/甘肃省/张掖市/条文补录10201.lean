import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第五十六条（节选）　违反本条例第二十条规定，经营单位拒不改正的，由城市管理综合执法部门将共享单车拖离现场，并可以对经营单位处二万元罚款。
同版引条前件
-/
def check_36941edfa4e5_56 : Rule :=
  ⟨⟨"36941edfa4e5", 20, 0, 0⟩, "经营单位拒不改正的，由城市管理综合执法部门将共享单车拖离现场，并可以对经营单位处二万元罚款"⟩
theorem rule_36941edfa4e5_56 (e : Evidence) :
    review check_36941edfa4e5_56 e = .triggerMatched ↔
      e.basis = check_36941edfa4e5_56.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_36941edfa4e5_56.remainder = .yes :=
  trigger_iff check_36941edfa4e5_56 e
example : tests check_36941edfa4e5_56 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
