import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第五十一条（节选）　违反本条例第三十八条第二款规定，
同一地方版本的明示违款条件
-/
def check_bd4abe27c286_51 : Rule :=
  ⟨⟨"bd4abe27c286", 38, 2, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_bd4abe27c286_51 (e : Evidence) :
    review check_bd4abe27c286_51 e = .triggerMatched ↔
      e.basis = check_bd4abe27c286_51.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_bd4abe27c286_51.remainder = .yes :=
  trigger_iff check_bd4abe27c286_51 e
example : tests check_bd4abe27c286_51 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第六十二条（节选）　违反本条例第十八条第二款规定，
同一地方版本的明示违款条件
-/
def check_28c4a859cadc_62 : Rule :=
  ⟨⟨"28c4a859cadc", 18, 2, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_28c4a859cadc_62 (e : Evidence) :
    review check_28c4a859cadc_62 e = .triggerMatched ↔
      e.basis = check_28c4a859cadc_62.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_28c4a859cadc_62.remainder = .yes :=
  trigger_iff check_28c4a859cadc_62 e
example : tests check_28c4a859cadc_62 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第五十二条（节选）　违反本条例第二十条规定，
同一地方版本的明示违条条件
-/
def check_65323869b786_52 : Rule :=
  ⟨⟨"65323869b786", 20, 0, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_65323869b786_52 (e : Evidence) :
    review check_65323869b786_52 e = .triggerMatched ↔
      e.basis = check_65323869b786_52.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_65323869b786_52.remainder = .yes :=
  trigger_iff check_65323869b786_52 e
example : tests check_65323869b786_52 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第五十六条（节选）　违反本条例第二十八条第一款规定，
同一地方版本的明示违款条件
-/
def check_65323869b786_56 : Rule :=
  ⟨⟨"65323869b786", 28, 1, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_65323869b786_56 (e : Evidence) :
    review check_65323869b786_56 e = .triggerMatched ↔
      e.basis = check_65323869b786_56.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_65323869b786_56.remainder = .yes :=
  trigger_iff check_65323869b786_56 e
example : tests check_65323869b786_56 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
