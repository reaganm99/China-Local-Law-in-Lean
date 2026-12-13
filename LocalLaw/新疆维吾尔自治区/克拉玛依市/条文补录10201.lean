import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《克拉玛依市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc571d2e4b83
原文节选
第二十五条（节选）　违反本条例第二十一条规定，由行业主管部门对相关经营者进行约谈，责令限期改正。
同版引条前件
-/
def check_d722b24661b9_25 : Rule :=
  ⟨⟨"d722b24661b9", 21, 0, 0⟩, "由行业主管部门对相关经营者进行约谈，责令限期改正"⟩
theorem rule_d722b24661b9_25 (e : Evidence) :
    review check_d722b24661b9_25 e = .triggerMatched ↔
      e.basis = check_d722b24661b9_25.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_d722b24661b9_25.remainder = .yes :=
  trigger_iff check_d722b24661b9_25 e
example : tests check_d722b24661b9_25 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
