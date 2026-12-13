import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文节选
第十条（节选）　停车场的用地性质，未经法定程序不得改变。
单项禁止记录核对
-/
def check_d8bfaac483b1_10 : Rule :=
  ⟨"停车场的用地性质，未经法定程序", ["不得改变"]⟩
theorem rule_d8bfaac483b1_10 (e : Evidence) :
    (review check_d8bfaac483b1_10 e = .noneOccurred ↔
      check_d8bfaac483b1_10.prohibitions ≠ [] ∧ e.scope check_d8bfaac483b1_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d8bfaac483b1_10.prohibitions, e.occurred s = .no) ∧
    (review check_d8bfaac483b1_10 e = .prohibitedSeen ↔
      check_d8bfaac483b1_10.prohibitions ≠ [] ∧ e.scope check_d8bfaac483b1_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d8bfaac483b1_10.prohibitions, e.occurred s = .yes) :=
  outcomes check_d8bfaac483b1_10 e
example : tests check_d8bfaac483b1_10 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
