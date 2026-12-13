import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文节选
第三十条（节选）　违反本条例第二十一条第（一）项规定，由住房和城乡建设主管部门责令恢复原状或者采取其他补救措施，处五十元罚款。
同版引项前件
-/
def check_645ab9e87136_30 : Rule :=
  ⟨⟨"645ab9e87136", 21, 0, 1⟩, "由住房和城乡建设主管部门责令恢复原状或者采取其他补救措施，处五十元罚款"⟩
theorem rule_645ab9e87136_30 (e : Evidence) :
    review check_645ab9e87136_30 e = .triggerMatched ↔
      e.basis = check_645ab9e87136_30.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_645ab9e87136_30.remainder = .yes :=
  trigger_iff check_645ab9e87136_30 e
example : tests check_645ab9e87136_30 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
