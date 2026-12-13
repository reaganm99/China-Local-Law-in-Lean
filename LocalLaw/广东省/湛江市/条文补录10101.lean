import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《湛江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb
原文节选
第十二条（节选）　依法确定的历史建筑保护名录不得擅自调整或者撤销。
单项禁止记录核对
-/
def check_80df0ed8ef3c_12 : Rule :=
  ⟨"依法确定的历史建筑保护名录", ["不得擅自调整或者撤销"]⟩
theorem rule_80df0ed8ef3c_12 (e : Evidence) :
    (review check_80df0ed8ef3c_12 e = .noneOccurred ↔
      check_80df0ed8ef3c_12.prohibitions ≠ [] ∧ e.scope check_80df0ed8ef3c_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_80df0ed8ef3c_12.prohibitions, e.occurred s = .no) ∧
    (review check_80df0ed8ef3c_12 e = .prohibitedSeen ↔
      check_80df0ed8ef3c_12.prohibitions ≠ [] ∧ e.scope check_80df0ed8ef3c_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_80df0ed8ef3c_12.prohibitions, e.occurred s = .yes) :=
  outcomes check_80df0ed8ef3c_12 e
example : tests check_80df0ed8ef3c_12 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
