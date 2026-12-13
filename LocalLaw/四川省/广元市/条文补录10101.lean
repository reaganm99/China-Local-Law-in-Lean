import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第五条（节选）　市场主体的正常生产经营活动受法律法规保护，任何组织或者个人不得侵犯。
单项禁止记录核对
-/
def check_d8e580e6f49d_5 : Rule :=
  ⟨"市场主体的正常生产经营活动受法律法规保护，任何组织或者个人", ["不得侵犯"]⟩
theorem rule_d8e580e6f49d_5 (e : Evidence) :
    (review check_d8e580e6f49d_5 e = .noneOccurred ↔
      check_d8e580e6f49d_5.prohibitions ≠ [] ∧ e.scope check_d8e580e6f49d_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d8e580e6f49d_5.prohibitions, e.occurred s = .no) ∧
    (review check_d8e580e6f49d_5 e = .prohibitedSeen ↔
      check_d8e580e6f49d_5.prohibitions ≠ [] ∧ e.scope check_d8e580e6f49d_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d8e580e6f49d_5.prohibitions, e.occurred s = .yes) :=
  outcomes check_d8e580e6f49d_5 e
example : tests check_d8e580e6f49d_5 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
原文节选
第二十二条（节选）　古柏按照树干外五十米划定保护范围，禁止在古柏保护范围内从事除保护措施外的建设活动。
单项禁止记录核对
-/
def check_d683bfa29475_22 : Rule :=
  ⟨"古柏按照树干外五十米划定保护范围，", ["禁止在古柏保护范围内从事除保护措施外的建设活动"]⟩
theorem rule_d683bfa29475_22 (e : Evidence) :
    (review check_d683bfa29475_22 e = .noneOccurred ↔
      check_d683bfa29475_22.prohibitions ≠ [] ∧ e.scope check_d683bfa29475_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d683bfa29475_22.prohibitions, e.occurred s = .no) ∧
    (review check_d683bfa29475_22 e = .prohibitedSeen ↔
      check_d683bfa29475_22.prohibitions ≠ [] ∧ e.scope check_d683bfa29475_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d683bfa29475_22.prohibitions, e.occurred s = .yes) :=
  outcomes check_d683bfa29475_22 e
example : tests check_d683bfa29475_22 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
