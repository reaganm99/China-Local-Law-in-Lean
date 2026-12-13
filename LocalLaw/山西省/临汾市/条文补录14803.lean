import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第二十二条（节选）　非宗教活动场所的文物保护单位保护范围内不得燃灯、烧纸、焚香。
单项禁止记录核对
-/
def check_ba257292c685_22 : Rule :=
  ⟨"非宗教活动场所的文物保护单位保护范围内", ["不得燃灯、烧纸、焚香"]⟩
theorem rule_ba257292c685_22 (e : Evidence) :
    (review check_ba257292c685_22 e = .noneOccurred ↔
      check_ba257292c685_22.prohibitions ≠ [] ∧ e.scope check_ba257292c685_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ba257292c685_22.prohibitions, e.occurred s = .no) ∧
    (review check_ba257292c685_22 e = .prohibitedSeen ↔
      check_ba257292c685_22.prohibitions ≠ [] ∧ e.scope check_ba257292c685_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ba257292c685_22.prohibitions, e.occurred s = .yes) :=
  outcomes check_ba257292c685_22 e
example : tests check_ba257292c685_22 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
