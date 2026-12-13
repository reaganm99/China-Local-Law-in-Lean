import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第五十九条（节选）　违反本条例第二十三条规定，非机动车驾驶人拒绝接受罚款处罚的，可以扣留该非机动车。
同版引条前件
-/
def check_924585373bff_59 : Rule :=
  ⟨⟨"924585373bff", 23, 0, 0⟩, "非机动车驾驶人拒绝接受罚款处罚的，可以扣留该非机动车"⟩
theorem rule_924585373bff_59 (e : Evidence) :
    review check_924585373bff_59 e = .triggerMatched ↔
      e.basis = check_924585373bff_59.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_924585373bff_59.remainder = .yes :=
  trigger_iff check_924585373bff_59 e
example : tests check_924585373bff_59 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
