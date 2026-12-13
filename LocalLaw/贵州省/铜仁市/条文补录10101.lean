import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《铜仁市梵净山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635
原文节选
第二十二条（节选）　三级保护区内，除人畜饮水、农业灌溉取水外，未经市人民政府同意，任何单位和个人不得从事经营性开发取用水资源。
单项禁止记录核对
-/
def check_8ecb6571db9f_22 : Rule :=
  ⟨"三级保护区内，除人畜饮水、农业灌溉取水外，未经市人民政府同意，任何单位和个人", ["不得从事经营性开发取用水资源"]⟩
theorem rule_8ecb6571db9f_22 (e : Evidence) :
    (review check_8ecb6571db9f_22 e = .noneOccurred ↔
      check_8ecb6571db9f_22.prohibitions ≠ [] ∧ e.scope check_8ecb6571db9f_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8ecb6571db9f_22.prohibitions, e.occurred s = .no) ∧
    (review check_8ecb6571db9f_22 e = .prohibitedSeen ↔
      check_8ecb6571db9f_22.prohibitions ≠ [] ∧ e.scope check_8ecb6571db9f_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8ecb6571db9f_22.prohibitions, e.occurred s = .yes) :=
  outcomes check_8ecb6571db9f_22 e
example : tests check_8ecb6571db9f_22 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
