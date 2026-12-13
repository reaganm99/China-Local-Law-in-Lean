import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第八十条（节选）　违反本条例第五十八条规定的，由交通运输主管部门对道路运输企业依法处罚。
同版引条前件
-/
def check_c558358b5288_80 : Rule :=
  ⟨⟨"c558358b5288", 58, 0, 0⟩, "由交通运输主管部门对道路运输企业依法处罚"⟩
theorem rule_c558358b5288_80 (e : Evidence) :
    review check_c558358b5288_80 e = .triggerMatched ↔
      e.basis = check_c558358b5288_80.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_c558358b5288_80.remainder = .yes :=
  trigger_iff check_c558358b5288_80 e
example : tests check_c558358b5288_80 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
