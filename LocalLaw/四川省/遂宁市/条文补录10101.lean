import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文节选
第四十一条（节选）　属于业主共有的公共绿地、公共场所、共用设施设备、物业服务用房等，任何单位和个人不得侵占、损坏。
单项禁止记录核对
-/
def check_8fcc0df56b5b_41 : Rule :=
  ⟨"属于业主共有的公共绿地、公共场所、共用设施设备、物业服务用房等，任何单位和个人", ["不得侵占、损坏"]⟩
theorem rule_8fcc0df56b5b_41 (e : Evidence) :
    (review check_8fcc0df56b5b_41 e = .noneOccurred ↔
      check_8fcc0df56b5b_41.prohibitions ≠ [] ∧ e.scope check_8fcc0df56b5b_41.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8fcc0df56b5b_41.prohibitions, e.occurred s = .no) ∧
    (review check_8fcc0df56b5b_41 e = .prohibitedSeen ↔
      check_8fcc0df56b5b_41.prohibitions ≠ [] ∧ e.scope check_8fcc0df56b5b_41.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8fcc0df56b5b_41.prohibitions, e.occurred s = .yes) :=
  outcomes check_8fcc0df56b5b_41 e
example : tests check_8fcc0df56b5b_41 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
