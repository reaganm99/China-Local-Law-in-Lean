import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第六十二条（节选）　违反本条例第三十六条第四款规定，未取得或者已丧失宗教教职人员资格而以宗教教职人员的身份从事活动的，按照假冒宗教教职人员行为处罚。
同版引款前件
-/
def check_2e018201071f_62 : Rule :=
  ⟨⟨"2e018201071f", 36, 4, 0⟩, "未取得或者已丧失宗教教职人员资格而以宗教教职人员的身份从事活动的，按照假冒宗教教职人员行为处罚"⟩
theorem rule_2e018201071f_62 (e : Evidence) :
    review check_2e018201071f_62 e = .triggerMatched ↔
      e.basis = check_2e018201071f_62.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_2e018201071f_62.remainder = .yes :=
  trigger_iff check_2e018201071f_62 e
example : tests check_2e018201071f_62 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第六十五条（节选）　违反本条例第五十一条规定，宗教团体、宗教院校和宗教活动场所造成文物损坏或者遗失的，按照文物保护法律、法规依法追究相关人员的责任。
同版引条前件
-/
def check_2e018201071f_65 : Rule :=
  ⟨⟨"2e018201071f", 51, 0, 0⟩, "宗教团体、宗教院校和宗教活动场所造成文物损坏或者遗失的，按照文物保护法律、法规依法追究相关人员的责任"⟩
theorem rule_2e018201071f_65 (e : Evidence) :
    review check_2e018201071f_65 e = .triggerMatched ↔
      e.basis = check_2e018201071f_65.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_2e018201071f_65.remainder = .yes :=
  trigger_iff check_2e018201071f_65 e
example : tests check_2e018201071f_65 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
