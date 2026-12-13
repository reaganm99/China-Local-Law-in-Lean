import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第四十一条（节选）　违反本办法第五条规定，电动自行车未取得行驶证和号牌上道路行驶的，处40元罚款。
同版引条前件
-/
def check_c6156c519629_41 : Rule :=
  ⟨⟨"c6156c519629", 5, 0, 0⟩, "电动自行车未取得行驶证和号牌上道路行驶的，处40元罚款"⟩
theorem rule_c6156c519629_41 (e : Evidence) :
    review check_c6156c519629_41 e = .triggerMatched ↔
      e.basis = check_c6156c519629_41.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_c6156c519629_41.remainder = .yes :=
  trigger_iff check_c6156c519629_41 e
example : tests check_c6156c519629_41 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第四十八条（节选）　违反本办法第三十二条第一款规定，驾驶超标电动自行车在限制或者禁止通行的道路行驶的，处200元罚款。
同版引款前件
-/
def check_c6156c519629_48 : Rule :=
  ⟨⟨"c6156c519629", 32, 1, 0⟩, "驾驶超标电动自行车在限制或者禁止通行的道路行驶的，处200元罚款"⟩
theorem rule_c6156c519629_48 (e : Evidence) :
    review check_c6156c519629_48 e = .triggerMatched ↔
      e.basis = check_c6156c519629_48.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_c6156c519629_48.remainder = .yes :=
  trigger_iff check_c6156c519629_48 e
example : tests check_c6156c519629_48 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
