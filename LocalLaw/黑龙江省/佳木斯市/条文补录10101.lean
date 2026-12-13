import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第三十九条（节选）　前期物业服务合同或者物业服务合同期限未满物业服务企业严禁擅自撤出。
单项禁止记录核对
-/
def check_1e496df3e292_39 : Rule :=
  ⟨"前期物业服务合同或者物业服务合同期限未满物业服务企业", ["严禁擅自撤出"]⟩
theorem rule_1e496df3e292_39 (e : Evidence) :
    (review check_1e496df3e292_39 e = .noneOccurred ↔
      check_1e496df3e292_39.prohibitions ≠ [] ∧ e.scope check_1e496df3e292_39.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1e496df3e292_39.prohibitions, e.occurred s = .no) ∧
    (review check_1e496df3e292_39 e = .prohibitedSeen ↔
      check_1e496df3e292_39.prohibitions ≠ [] ∧ e.scope check_1e496df3e292_39.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1e496df3e292_39.prohibitions, e.occurred s = .yes) :=
  outcomes check_1e496df3e292_39 e
example : tests check_1e496df3e292_39 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
