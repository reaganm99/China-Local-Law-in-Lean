import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《九江市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3
原文节选
第二十六条（节选）　违反本条例第二十条第二款规定，水利工程管理单位、经营管理者逾期不拆除、不清理经批准报废的水利工程，发生安全事故的，由水利工程管理单位、经营管理者依法承担法律责任。
同版引款前件
-/
def check_100dfc0d8cc8_26 : Rule :=
  ⟨⟨"100dfc0d8cc8", 20, 2, 0⟩, "水利工程管理单位、经营管理者逾期不拆除、不清理经批准报废的水利工程，发生安全事故的，由水利工程管理单位、经营管理者依法承担法律责任"⟩
theorem rule_100dfc0d8cc8_26 (e : Evidence) :
    review check_100dfc0d8cc8_26 e = .triggerMatched ↔
      e.basis = check_100dfc0d8cc8_26.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_100dfc0d8cc8_26.remainder = .yes :=
  trigger_iff check_100dfc0d8cc8_26 e
example : tests check_100dfc0d8cc8_26 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
