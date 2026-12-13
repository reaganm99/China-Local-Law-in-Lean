import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文节选
第四十条（节选）　违反本条例第三十三条第一款规定的，由市质量技术监督行政主管部门依法依规予以处罚。
同版引款前件
-/
def check_8541475737e4_40 : Rule :=
  ⟨⟨"8541475737e4", 33, 1, 0⟩, "由市质量技术监督行政主管部门依法依规予以处罚"⟩
theorem rule_8541475737e4_40 (e : Evidence) :
    review check_8541475737e4_40 e = .triggerMatched ↔
      e.basis = check_8541475737e4_40.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_8541475737e4_40.remainder = .yes :=
  trigger_iff check_8541475737e4_40 e
example : tests check_8541475737e4_40 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
