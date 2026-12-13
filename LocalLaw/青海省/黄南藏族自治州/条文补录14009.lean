import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第十七条（节选）　在历史文化名城保护规划确定的核心保护范围内，不得进行新建、扩建活动。
单项禁止记录核对
-/
def check_a2c899b65792_17 : Rule :=
  ⟨"在历史文化名城保护规划确定的核心保护范围内，", ["不得进行新建、扩建活动"]⟩
theorem rule_a2c899b65792_17 (e : Evidence) :
    (review check_a2c899b65792_17 e = .noneOccurred ↔
      check_a2c899b65792_17.prohibitions ≠ [] ∧ e.scope check_a2c899b65792_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a2c899b65792_17.prohibitions, e.occurred s = .no) ∧
    (review check_a2c899b65792_17 e = .prohibitedSeen ↔
      check_a2c899b65792_17.prohibitions ≠ [] ∧ e.scope check_a2c899b65792_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a2c899b65792_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_a2c899b65792_17 e
example : tests check_a2c899b65792_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
