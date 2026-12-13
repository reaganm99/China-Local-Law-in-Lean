import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第三十八条（节选）　公交专用时段内，除交通标志、交通标线允许借用公交专用车道行驶的车辆外，其他车辆禁止在公交专用车道内行驶。
单项禁止记录核对
-/
def check_3b38080ff161_38 : Rule :=
  ⟨"公交专用时段内，除交通标志、交通标线允许借用公交专用车道行驶的车辆外，其他车辆", ["禁止在公交专用车道内行驶"]⟩
theorem rule_3b38080ff161_38 (e : Evidence) :
    (review check_3b38080ff161_38 e = .noneOccurred ↔
      check_3b38080ff161_38.prohibitions ≠ [] ∧ e.scope check_3b38080ff161_38.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3b38080ff161_38.prohibitions, e.occurred s = .no) ∧
    (review check_3b38080ff161_38 e = .prohibitedSeen ↔
      check_3b38080ff161_38.prohibitions ≠ [] ∧ e.scope check_3b38080ff161_38.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3b38080ff161_38.prohibitions, e.occurred s = .yes) :=
  outcomes check_3b38080ff161_38 e
example : tests check_3b38080ff161_38 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
