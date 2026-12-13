import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第十条（节选）　任何单位或者个人不得以任何形式非法干预收费公路的经营管理，不得挤占、挪用收费公路车辆通行费。
并列禁止记录核对
-/
def check_7c328f5835db_10 : Rule :=
  ⟨"任何单位或者个人", ["不得以任何形式非法干预收费公路的经营管理", "不得挤占、挪用收费公路车辆通行费"]⟩
theorem rule_7c328f5835db_10 (e : Evidence) :
    (review check_7c328f5835db_10 e = .noneOccurred ↔
      check_7c328f5835db_10.prohibitions ≠ [] ∧ e.scope check_7c328f5835db_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7c328f5835db_10.prohibitions, e.occurred s = .no) ∧
    (review check_7c328f5835db_10 e = .prohibitedSeen ↔
      check_7c328f5835db_10.prohibitions ≠ [] ∧ e.scope check_7c328f5835db_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7c328f5835db_10.prohibitions, e.occurred s = .yes) :=
  outcomes check_7c328f5835db_10 e
example : tests check_7c328f5835db_10 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement
