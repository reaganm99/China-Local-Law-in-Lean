import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第四十九条（节选）　违反本条例第二十九条第（一）项规定的，
同一地方版本的明示违项条件
-/
def check_0256bb63654b_49 : Rule :=
  ⟨⟨"0256bb63654b", 29, 0, 1⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_0256bb63654b_49 (e : Evidence) :
    review check_0256bb63654b_49 e = .triggerMatched ↔
      e.basis = check_0256bb63654b_49.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_0256bb63654b_49.remainder = .yes :=
  trigger_iff check_0256bb63654b_49 e
example : tests check_0256bb63654b_49 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第四十一条（节选）　违反本办法第二十一条规定，
同一地方版本的明示违条条件
-/
def check_2e9ac0e0265f_41 : Rule :=
  ⟨⟨"2e9ac0e0265f", 21, 0, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_2e9ac0e0265f_41 (e : Evidence) :
    review check_2e9ac0e0265f_41 e = .triggerMatched ↔
      e.basis = check_2e9ac0e0265f_41.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_2e9ac0e0265f_41.remainder = .yes :=
  trigger_iff check_2e9ac0e0265f_41 e
example : tests check_2e9ac0e0265f_41 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《黑龙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b027a33faa
原文节选
第二十八条（节选）　违反本条例第十条第二款规定，
同一地方版本的明示违款条件
-/
def check_4d08e0b01843_28 : Rule :=
  ⟨⟨"4d08e0b01843", 10, 2, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_4d08e0b01843_28 (e : Evidence) :
    review check_4d08e0b01843_28 e = .triggerMatched ↔
      e.basis = check_4d08e0b01843_28.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_4d08e0b01843_28.remainder = .yes :=
  trigger_iff check_4d08e0b01843_28 e
example : tests check_4d08e0b01843_28 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
