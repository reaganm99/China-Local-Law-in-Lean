import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第十四条（节选）　在线下办理的事项，不得强制要求申请人先到网上预约或者在线提交申请材料。
单项禁止记录核对
-/
def check_8dd29563165c_14 : Rule :=
  ⟨"在线下办理的事项，", ["不得强制要求申请人先到网上预约或者在线提交申请材料"]⟩
theorem rule_8dd29563165c_14 (e : Evidence) :
    (review check_8dd29563165c_14 e = .noneOccurred ↔
      check_8dd29563165c_14.prohibitions ≠ [] ∧ e.scope check_8dd29563165c_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8dd29563165c_14.prohibitions, e.occurred s = .no) ∧
    (review check_8dd29563165c_14 e = .prohibitedSeen ↔
      check_8dd29563165c_14.prohibitions ≠ [] ∧ e.scope check_8dd29563165c_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8dd29563165c_14.prohibitions, e.occurred s = .yes) :=
  outcomes check_8dd29563165c_14 e
example : tests check_8dd29563165c_14 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
