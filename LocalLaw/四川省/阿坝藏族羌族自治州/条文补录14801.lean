import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第二十三条（节选）　森林草原高火险区内，未经批准，不得建设非管理性生活用房建筑物、构筑物等。
单项禁止记录核对
-/
def check_16a9b8ecc40f_23 : Rule :=
  ⟨"森林草原高火险区内，未经批准，", ["不得建设非管理性生活用房建筑物、构筑物等"]⟩
theorem rule_16a9b8ecc40f_23 (e : Evidence) :
    (review check_16a9b8ecc40f_23 e = .noneOccurred ↔
      check_16a9b8ecc40f_23.prohibitions ≠ [] ∧ e.scope check_16a9b8ecc40f_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_16a9b8ecc40f_23.prohibitions, e.occurred s = .no) ∧
    (review check_16a9b8ecc40f_23 e = .prohibitedSeen ↔
      check_16a9b8ecc40f_23.prohibitions ≠ [] ∧ e.scope check_16a9b8ecc40f_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_16a9b8ecc40f_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_16a9b8ecc40f_23 e
example : tests check_16a9b8ecc40f_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
