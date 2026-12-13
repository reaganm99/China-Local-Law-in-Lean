import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《十堰市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
原文节选
第二十二条（节选）　山体保护范围内不得办理矿产开发许可，已批准开发的矿山到期依法关停。
单项禁止记录核对
-/
def check_7adbee12c46d_22 : Rule :=
  ⟨"山体保护范围内", ["不得办理矿产开发许可，已批准开发的矿山到期依法关停"]⟩
theorem rule_7adbee12c46d_22 (e : Evidence) :
    (review check_7adbee12c46d_22 e = .noneOccurred ↔
      check_7adbee12c46d_22.prohibitions ≠ [] ∧ e.scope check_7adbee12c46d_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7adbee12c46d_22.prohibitions, e.occurred s = .no) ∧
    (review check_7adbee12c46d_22 e = .prohibitedSeen ↔
      check_7adbee12c46d_22.prohibitions ≠ [] ∧ e.scope check_7adbee12c46d_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7adbee12c46d_22.prohibitions, e.occurred s = .yes) :=
  outcomes check_7adbee12c46d_22 e
example : tests check_7adbee12c46d_22 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
