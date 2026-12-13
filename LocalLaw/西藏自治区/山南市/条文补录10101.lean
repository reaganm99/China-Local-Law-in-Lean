import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文节选
第十六条（节选）　农牧民自用采挖的砂石料不得销售。
单项禁止记录核对
-/
def check_ad216f7c397d_16 : Rule :=
  ⟨"农牧民自用采挖的砂石料", ["不得销售"]⟩
theorem rule_ad216f7c397d_16 (e : Evidence) :
    (review check_ad216f7c397d_16 e = .noneOccurred ↔
      check_ad216f7c397d_16.prohibitions ≠ [] ∧ e.scope check_ad216f7c397d_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ad216f7c397d_16.prohibitions, e.occurred s = .no) ∧
    (review check_ad216f7c397d_16 e = .prohibitedSeen ↔
      check_ad216f7c397d_16.prohibitions ≠ [] ∧ e.scope check_ad216f7c397d_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ad216f7c397d_16.prohibitions, e.occurred s = .yes) :=
  outcomes check_ad216f7c397d_16 e
example : tests check_ad216f7c397d_16 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文节选
第二十二条（节选）　在羊卓雍错核心保护区内禁止捕鱼。
单项禁止记录核对
-/
def check_0a781e34c219_22 : Rule :=
  ⟨"在羊卓雍错核心保护区内", ["禁止捕鱼"]⟩
theorem rule_0a781e34c219_22 (e : Evidence) :
    (review check_0a781e34c219_22 e = .noneOccurred ↔
      check_0a781e34c219_22.prohibitions ≠ [] ∧ e.scope check_0a781e34c219_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0a781e34c219_22.prohibitions, e.occurred s = .no) ∧
    (review check_0a781e34c219_22 e = .prohibitedSeen ↔
      check_0a781e34c219_22.prohibitions ≠ [] ∧ e.scope check_0a781e34c219_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0a781e34c219_22.prohibitions, e.occurred s = .yes) :=
  outcomes check_0a781e34c219_22 e
example : tests check_0a781e34c219_22 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
