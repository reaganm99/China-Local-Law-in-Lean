import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第二十条（节选）　水域管理区、生态控制区内禁止采砂活动，禁采工作实行属地管理。
单项禁止记录核对
-/
def check_e4bb4907277a_20 : Rule :=
  ⟨"水域管理区、生态控制区内", ["禁止采砂活动，禁采工作实行属地管理"]⟩
theorem rule_e4bb4907277a_20 (e : Evidence) :
    (review check_e4bb4907277a_20 e = .noneOccurred ↔
      check_e4bb4907277a_20.prohibitions ≠ [] ∧ e.scope check_e4bb4907277a_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e4bb4907277a_20.prohibitions, e.occurred s = .no) ∧
    (review check_e4bb4907277a_20 e = .prohibitedSeen ↔
      check_e4bb4907277a_20.prohibitions ≠ [] ∧ e.scope check_e4bb4907277a_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e4bb4907277a_20.prohibitions, e.occurred s = .yes) :=
  outcomes check_e4bb4907277a_20 e
example : tests check_e4bb4907277a_20 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
