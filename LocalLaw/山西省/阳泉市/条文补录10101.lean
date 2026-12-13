import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文节选
第二十三条（节选）　公共场所、工作场所的室内区域以及公共交通工具内禁止吸烟。
单项禁止记录核对
-/
def check_3ae52e018cc5_23 : Rule :=
  ⟨"公共场所、工作场所的室内区域以及公共交通工具内", ["禁止吸烟"]⟩
theorem rule_3ae52e018cc5_23 (e : Evidence) :
    (review check_3ae52e018cc5_23 e = .noneOccurred ↔
      check_3ae52e018cc5_23.prohibitions ≠ [] ∧ e.scope check_3ae52e018cc5_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3ae52e018cc5_23.prohibitions, e.occurred s = .no) ∧
    (review check_3ae52e018cc5_23 e = .prohibitedSeen ↔
      check_3ae52e018cc5_23.prohibitions ≠ [] ∧ e.scope check_3ae52e018cc5_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3ae52e018cc5_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_3ae52e018cc5_23 e
example : tests check_3ae52e018cc5_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
