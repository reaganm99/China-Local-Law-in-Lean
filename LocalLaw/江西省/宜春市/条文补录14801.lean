import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第五十五条（节选）　业主交存的建筑物及其附属设施的维修资金属于业主所有，专项用于物业保修期满后物业共用部位和共用设施设备的维修、更新、改造，不得挪作他用。
单项禁止记录核对
-/
def check_a7d2d527fada_55 : Rule :=
  ⟨"业主交存的建筑物及其附属设施的维修资金属于业主所有，专项用于物业保修期满后物业共用部位和共用设施设备的维修、更新、改造，", ["不得挪作他用"]⟩
theorem rule_a7d2d527fada_55 (e : Evidence) :
    (review check_a7d2d527fada_55 e = .noneOccurred ↔
      check_a7d2d527fada_55.prohibitions ≠ [] ∧ e.scope check_a7d2d527fada_55.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a7d2d527fada_55.prohibitions, e.occurred s = .no) ∧
    (review check_a7d2d527fada_55 e = .prohibitedSeen ↔
      check_a7d2d527fada_55.prohibitions ≠ [] ∧ e.scope check_a7d2d527fada_55.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a7d2d527fada_55.prohibitions, e.occurred s = .yes) :=
  outcomes check_a7d2d527fada_55 e
example : tests check_a7d2d527fada_55 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
