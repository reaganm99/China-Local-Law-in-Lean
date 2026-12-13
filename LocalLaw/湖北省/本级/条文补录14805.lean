import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《湖北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cbe179a7ef3
原文节选
第二十三条（节选）　任何单位和个人不得擅自拆除公共体育设施，不得擅自改变公共体育设施的功能、用途或者妨碍其正常运行，不得侵占、挪用公共体育设施。
并列禁止记录核对
-/
def check_6b7b02789fb2_23 : Rule :=
  ⟨"任何单位和个人", ["不得擅自拆除公共体育设施", "不得擅自改变公共体育设施的功能、用途或者妨碍其正常运行", "不得侵占、挪用公共体育设施"]⟩
theorem rule_6b7b02789fb2_23 (e : Evidence) :
    (review check_6b7b02789fb2_23 e = .noneOccurred ↔
      check_6b7b02789fb2_23.prohibitions ≠ [] ∧ e.scope check_6b7b02789fb2_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6b7b02789fb2_23.prohibitions, e.occurred s = .no) ∧
    (review check_6b7b02789fb2_23 e = .prohibitedSeen ↔
      check_6b7b02789fb2_23.prohibitions ≠ [] ∧ e.scope check_6b7b02789fb2_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6b7b02789fb2_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_6b7b02789fb2_23 e
example : tests check_6b7b02789fb2_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement
