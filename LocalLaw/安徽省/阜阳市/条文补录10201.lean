import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第三十六条（节选）　违反本条例第二十一条第一款规定，通过暗管、渗井、渗坑、灌注等方式，违法排放污染物的，依照有关法律法规规定给予处罚。
同版引款前件
-/
def check_399ec06182be_36 : Rule :=
  ⟨⟨"399ec06182be", 21, 1, 0⟩, "通过暗管、渗井、渗坑、灌注等方式，违法排放污染物的，依照有关法律法规规定给予处罚"⟩
theorem rule_399ec06182be_36 (e : Evidence) :
    review check_399ec06182be_36 e = .triggerMatched ↔
      e.basis = check_399ec06182be_36.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_399ec06182be_36.remainder = .yes :=
  trigger_iff check_399ec06182be_36 e
example : tests check_399ec06182be_36 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
