import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第二十五条（节选）　物业管理区域内按照规划建设的配套建筑及设施设备，不得改变使用性质。
单项禁止记录核对
-/
def check_7544b42e8e33_25 : Rule :=
  ⟨"物业管理区域内按照规划建设的配套建筑及设施设备，", ["不得改变使用性质"]⟩
theorem rule_7544b42e8e33_25 (e : Evidence) :
    (review check_7544b42e8e33_25 e = .noneOccurred ↔
      check_7544b42e8e33_25.prohibitions ≠ [] ∧ e.scope check_7544b42e8e33_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7544b42e8e33_25.prohibitions, e.occurred s = .no) ∧
    (review check_7544b42e8e33_25 e = .prohibitedSeen ↔
      check_7544b42e8e33_25.prohibitions ≠ [] ∧ e.scope check_7544b42e8e33_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7544b42e8e33_25.prohibitions, e.occurred s = .yes) :=
  outcomes check_7544b42e8e33_25 e
example : tests check_7544b42e8e33_25 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
