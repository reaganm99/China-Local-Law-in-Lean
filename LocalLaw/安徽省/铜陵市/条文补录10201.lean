import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《铜陵市城市生活污水排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a388d625436
原文节选
第二十条（节选）　违反本条例第八条第二款规定，食品摊贩经营者未按照规定的地点、方式倾倒生活污水的，由城市管理行政执法部门处五十元罚款。
同版引款前件
-/
def check_0ab94f3eed60_20 : Rule :=
  ⟨⟨"0ab94f3eed60", 8, 2, 0⟩, "食品摊贩经营者未按照规定的地点、方式倾倒生活污水的，由城市管理行政执法部门处五十元罚款"⟩
theorem rule_0ab94f3eed60_20 (e : Evidence) :
    review check_0ab94f3eed60_20 e = .triggerMatched ↔
      e.basis = check_0ab94f3eed60_20.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_0ab94f3eed60_20.remainder = .yes :=
  trigger_iff check_0ab94f3eed60_20 e
example : tests check_0ab94f3eed60_20 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
