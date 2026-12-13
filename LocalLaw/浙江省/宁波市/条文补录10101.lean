import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第三十六条（节选）　任何单位和个人不得利用信息系统从事危害国家安全，损害国家利益、集体利益和公民合法权益的活动，不得危害信息系统的安全。
并列禁止记录核对
-/
def check_ee8ab006d478_36 : Rule :=
  ⟨"任何单位和个人", ["不得利用信息系统从事危害国家安全，损害国家利益、集体利益和公民合法权益的活动", "不得危害信息系统的安全"]⟩
theorem rule_ee8ab006d478_36 (e : Evidence) :
    (review check_ee8ab006d478_36 e = .noneOccurred ↔
      check_ee8ab006d478_36.prohibitions ≠ [] ∧ e.scope check_ee8ab006d478_36.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ee8ab006d478_36.prohibitions, e.occurred s = .no) ∧
    (review check_ee8ab006d478_36 e = .prohibitedSeen ↔
      check_ee8ab006d478_36.prohibitions ≠ [] ∧ e.scope check_ee8ab006d478_36.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ee8ab006d478_36.prohibitions, e.occurred s = .yes) :=
  outcomes check_ee8ab006d478_36 e
example : tests check_ee8ab006d478_36 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement
