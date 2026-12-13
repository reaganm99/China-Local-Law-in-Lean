import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第四十九条（节选）　违反本条例第二十条规定的，依照有关法律、行政法规的相关规定予以处罚。
同版引条前件
-/
def check_481862debaf4_49 : Rule :=
  ⟨⟨"481862debaf4", 20, 0, 0⟩, "依照有关法律、行政法规的相关规定予以处罚"⟩
theorem rule_481862debaf4_49 (e : Evidence) :
    review check_481862debaf4_49 e = .triggerMatched ↔
      e.basis = check_481862debaf4_49.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_481862debaf4_49.remainder = .yes :=
  trigger_iff check_481862debaf4_49 e
example : tests check_481862debaf4_49 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
