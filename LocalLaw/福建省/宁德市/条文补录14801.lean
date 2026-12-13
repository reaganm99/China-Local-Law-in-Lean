import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
原文节选
第八条（节选）　已纳入控制性详细规划的停车场用地，未经原审批机关批准，不得变更。
单项禁止记录核对
-/
def check_9fa9361329b2_8 : Rule :=
  ⟨"已纳入控制性详细规划的停车场用地，未经原审批机关批准，", ["不得变更"]⟩
theorem rule_9fa9361329b2_8 (e : Evidence) :
    (review check_9fa9361329b2_8 e = .noneOccurred ↔
      check_9fa9361329b2_8.prohibitions ≠ [] ∧ e.scope check_9fa9361329b2_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9fa9361329b2_8.prohibitions, e.occurred s = .no) ∧
    (review check_9fa9361329b2_8 e = .prohibitedSeen ↔
      check_9fa9361329b2_8.prohibitions ≠ [] ∧ e.scope check_9fa9361329b2_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9fa9361329b2_8.prohibitions, e.occurred s = .yes) :=
  outcomes check_9fa9361329b2_8 e
example : tests check_9fa9361329b2_8 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
