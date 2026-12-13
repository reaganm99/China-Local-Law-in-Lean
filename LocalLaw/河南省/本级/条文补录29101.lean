import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第三十四条（节选）　违反本办法第十三条规定，
同一地方版本的明示违条条件
-/
def check_7cfaf9c5b680_34 : Rule :=
  ⟨⟨"7cfaf9c5b680", 13, 0, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_7cfaf9c5b680_34 (e : Evidence) :
    review check_7cfaf9c5b680_34 e = .triggerMatched ↔
      e.basis = check_7cfaf9c5b680_34.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_7cfaf9c5b680_34.remainder = .yes :=
  trigger_iff check_7cfaf9c5b680_34 e
example : tests check_7cfaf9c5b680_34 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第三十五条（节选）　违反本办法第十二条规定的，
同一地方版本的明示违条条件
-/
def check_7cfaf9c5b680_35 : Rule :=
  ⟨⟨"7cfaf9c5b680", 12, 0, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_7cfaf9c5b680_35 (e : Evidence) :
    review check_7cfaf9c5b680_35 e = .triggerMatched ↔
      e.basis = check_7cfaf9c5b680_35.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_7cfaf9c5b680_35.remainder = .yes :=
  trigger_iff check_7cfaf9c5b680_35 e
example : tests check_7cfaf9c5b680_35 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第三十七条（节选）　违反本办法第二十八条规定，
同一地方版本的明示违条条件
-/
def check_7cfaf9c5b680_37 : Rule :=
  ⟨⟨"7cfaf9c5b680", 28, 0, 0⟩, "同条后文中与本项引用对应的全部附加条件"⟩
theorem rule_7cfaf9c5b680_37 (e : Evidence) :
    review check_7cfaf9c5b680_37 e = .triggerMatched ↔
      e.basis = check_7cfaf9c5b680_37.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_7cfaf9c5b680_37.remainder = .yes :=
  trigger_iff check_7cfaf9c5b680_37 e
example : tests check_7cfaf9c5b680_37 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
