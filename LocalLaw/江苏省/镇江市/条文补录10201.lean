import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第四十九条（节选）　违反本条例第十九条规定，从事新建、改建、扩建活动的，依照有关法律、法规规定予以处罚。
同版引条前件
-/
def check_cb9e1d1b3a21_49 : Rule :=
  ⟨⟨"cb9e1d1b3a21", 19, 0, 0⟩, "从事新建、改建、扩建活动的，依照有关法律、法规规定予以处罚"⟩
theorem rule_cb9e1d1b3a21_49 (e : Evidence) :
    review check_cb9e1d1b3a21_49 e = .triggerMatched ↔
      e.basis = check_cb9e1d1b3a21_49.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_cb9e1d1b3a21_49.remainder = .yes :=
  trigger_iff check_cb9e1d1b3a21_49 e
example : tests check_cb9e1d1b3a21_49 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
