import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第四条（节选）　市场主体的财产权利以及其他合法权益和企业经营者的人身权利、财产权利以及其他合法权益受法律保护，任何组织或者个人不得侵犯。
单项禁止记录核对
-/
def check_493a3e7989c6_4 : Rule :=
  ⟨"市场主体的财产权利以及其他合法权益和企业经营者的人身权利、财产权利以及其他合法权益受法律保护，任何组织或者个人", ["不得侵犯"]⟩
theorem rule_493a3e7989c6_4 (e : Evidence) :
    (review check_493a3e7989c6_4 e = .noneOccurred ↔
      check_493a3e7989c6_4.prohibitions ≠ [] ∧ e.scope check_493a3e7989c6_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_493a3e7989c6_4.prohibitions, e.occurred s = .no) ∧
    (review check_493a3e7989c6_4 e = .prohibitedSeen ↔
      check_493a3e7989c6_4.prohibitions ≠ [] ∧ e.scope check_493a3e7989c6_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_493a3e7989c6_4.prohibitions, e.occurred s = .yes) :=
  outcomes check_493a3e7989c6_4 e
example : tests check_493a3e7989c6_4 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
