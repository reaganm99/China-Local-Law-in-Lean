import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《阜新市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701847a169adb7aa5
原文节选
第十三条（节选）　申请材料内容不得涉及国家秘密、商业秘密或者个人隐私。
单项禁止记录核对
-/
def check_4ce0517cf3b1_13 : Rule :=
  ⟨"申请材料内容", ["不得涉及国家秘密、商业秘密或者个人隐私"]⟩
theorem rule_4ce0517cf3b1_13 (e : Evidence) :
    (review check_4ce0517cf3b1_13 e = .noneOccurred ↔
      check_4ce0517cf3b1_13.prohibitions ≠ [] ∧ e.scope check_4ce0517cf3b1_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4ce0517cf3b1_13.prohibitions, e.occurred s = .no) ∧
    (review check_4ce0517cf3b1_13 e = .prohibitedSeen ↔
      check_4ce0517cf3b1_13.prohibitions ≠ [] ∧ e.scope check_4ce0517cf3b1_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4ce0517cf3b1_13.prohibitions, e.occurred s = .yes) :=
  outcomes check_4ce0517cf3b1_13 e
example : tests check_4ce0517cf3b1_13 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
