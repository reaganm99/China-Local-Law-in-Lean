import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文节选
第三十九条（节选）　违反本条例第二十七条规定，发出超过国家标准的噪声，对违法行为人依照《中华人民共和国噪声污染防治法》《四川省环境保护条例》有关规定处罚。
同版引条前件
-/
def check_74345f4028a3_39 : Rule :=
  ⟨⟨"74345f4028a3", 27, 0, 0⟩, "发出超过国家标准的噪声，对违法行为人依照《中华人民共和国噪声污染防治法》《四川省环境保护条例》有关规定处罚"⟩
theorem rule_74345f4028a3_39 (e : Evidence) :
    review check_74345f4028a3_39 e = .triggerMatched ↔
      e.basis = check_74345f4028a3_39.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_74345f4028a3_39.remainder = .yes :=
  trigger_iff check_74345f4028a3_39 e
example : tests check_74345f4028a3_39 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
