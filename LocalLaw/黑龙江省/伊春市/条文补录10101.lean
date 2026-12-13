import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第三十九条（节选）　申请变更的内容不符合控制性详细规划的，城乡规划主管部门不得批准。
单项禁止记录核对
-/
def check_e661935c6fa3_39 : Rule :=
  ⟨"申请变更的内容不符合控制性详细规划的，城乡规划主管部门", ["不得批准"]⟩
theorem rule_e661935c6fa3_39 (e : Evidence) :
    (review check_e661935c6fa3_39 e = .noneOccurred ↔
      check_e661935c6fa3_39.prohibitions ≠ [] ∧ e.scope check_e661935c6fa3_39.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e661935c6fa3_39.prohibitions, e.occurred s = .no) ∧
    (review check_e661935c6fa3_39 e = .prohibitedSeen ↔
      check_e661935c6fa3_39.prohibitions ≠ [] ∧ e.scope check_e661935c6fa3_39.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e661935c6fa3_39.prohibitions, e.occurred s = .yes) :=
  outcomes check_e661935c6fa3_39 e
example : tests check_e661935c6fa3_39 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
