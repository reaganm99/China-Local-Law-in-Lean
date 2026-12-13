import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文节选
第三十条（节选）　新建、扩建、改建的城市道路交付使用后5年内，大修的城市道路竣工后3年内，不得挖掘。
单项禁止记录核对
-/
def check_a8236ae3b22d_30 : Rule :=
  ⟨"新建、扩建、改建的城市道路交付使用后5年内，大修的城市道路竣工后3年内，", ["不得挖掘"]⟩
theorem rule_a8236ae3b22d_30 (e : Evidence) :
    (review check_a8236ae3b22d_30 e = .noneOccurred ↔
      check_a8236ae3b22d_30.prohibitions ≠ [] ∧ e.scope check_a8236ae3b22d_30.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a8236ae3b22d_30.prohibitions, e.occurred s = .no) ∧
    (review check_a8236ae3b22d_30 e = .prohibitedSeen ↔
      check_a8236ae3b22d_30.prohibitions ≠ [] ∧ e.scope check_a8236ae3b22d_30.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a8236ae3b22d_30.prohibitions, e.occurred s = .yes) :=
  outcomes check_a8236ae3b22d_30 e
example : tests check_a8236ae3b22d_30 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
