import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《银川市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825d79b6846
原文节选
第四条（节选）　在公园、广场人群密集区域和举行集会、重大活动时禁止吸烟。
单项禁止记录核对
-/
def check_ba9a56074b51_4 : Rule :=
  ⟨"在公园、广场人群密集区域和举行集会、重大活动时", ["禁止吸烟"]⟩
theorem rule_ba9a56074b51_4 (e : Evidence) :
    (review check_ba9a56074b51_4 e = .noneOccurred ↔
      check_ba9a56074b51_4.prohibitions ≠ [] ∧ e.scope check_ba9a56074b51_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ba9a56074b51_4.prohibitions, e.occurred s = .no) ∧
    (review check_ba9a56074b51_4 e = .prohibitedSeen ↔
      check_ba9a56074b51_4.prohibitions ≠ [] ∧ e.scope check_ba9a56074b51_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ba9a56074b51_4.prohibitions, e.occurred s = .yes) :=
  outcomes check_ba9a56074b51_4 e
example : tests check_ba9a56074b51_4 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
