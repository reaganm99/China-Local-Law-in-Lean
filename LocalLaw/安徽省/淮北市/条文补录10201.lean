import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文节选
第三十二条（节选）　违反本条例第十九条规定，大型户外广告设施的设置期限届满后，设置人未在规定期限内拆除户外广告的，由城市管理部门责令限期拆除，逾期未拆除的，可处以五百元以上二千五百元以下的罚款。
同版引条前件
-/
def check_5ccb4ed885ae_32 : Rule :=
  ⟨⟨"5ccb4ed885ae", 19, 0, 0⟩, "大型户外广告设施的设置期限届满后，设置人未在规定期限内拆除户外广告的，由城市管理部门责令限期拆除，逾期未拆除的，可处以五百元以上二千五百元以下的罚款"⟩
theorem rule_5ccb4ed885ae_32 (e : Evidence) :
    review check_5ccb4ed885ae_32 e = .triggerMatched ↔
      e.basis = check_5ccb4ed885ae_32.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_5ccb4ed885ae_32.remainder = .yes :=
  trigger_iff check_5ccb4ed885ae_32 e
example : tests check_5ccb4ed885ae_32 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
