import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《辽宁省农村集体资产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860cc5b1ff0
原文节选
第二十六条（节选）　违反本条例第二十四条规定，
同一地方版本的明示违条条件
-/
def check_5695f3c00412_26 : Rule :=
  ⟨⟨"5695f3c00412", 24, 0, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_5695f3c00412_26 (e : Evidence) :
    review check_5695f3c00412_26 e = .triggerMatched ↔
      e.basis = check_5695f3c00412_26.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_5695f3c00412_26.remainder = .yes :=
  trigger_iff check_5695f3c00412_26 e
example : tests check_5695f3c00412_26 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第三十九条（节选）　违反本条例第十九条第二款规定，
同一地方版本的明示违款条件
-/
def check_f7b27afeea21_39 : Rule :=
  ⟨⟨"f7b27afeea21", 19, 2, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_f7b27afeea21_39 (e : Evidence) :
    review check_f7b27afeea21_39 e = .triggerMatched ↔
      e.basis = check_f7b27afeea21_39.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_f7b27afeea21_39.remainder = .yes :=
  trigger_iff check_f7b27afeea21_39 e
example : tests check_f7b27afeea21_39 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第三十四条（节选）　违反本条例第十七条规定，
同一地方版本的明示违条条件
-/
def check_8f1a263e830b_34 : Rule :=
  ⟨⟨"8f1a263e830b", 17, 0, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_8f1a263e830b_34 (e : Evidence) :
    review check_8f1a263e830b_34 e = .triggerMatched ↔
      e.basis = check_8f1a263e830b_34.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_8f1a263e830b_34.remainder = .yes :=
  trigger_iff check_8f1a263e830b_34 e
example : tests check_8f1a263e830b_34 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
