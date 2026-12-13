import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《固原市须弥山石窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c972e6fb6
原文节选
第十四条（节选）　须弥山石窟保护范围内的土地不得非法占有、抵押、承包、转让或者赠与、出租，不得作为企业资产经营，不得用于不利于须弥山石窟保护的其他活动。
并列禁止记录核对
-/
def check_03a2da79ab3e_14 : Rule :=
  ⟨"须弥山石窟保护范围内的土地", ["不得非法占有、抵押、承包、转让或者赠与、出租", "不得作为企业资产经营", "不得用于不利于须弥山石窟保护的其他活动"]⟩
theorem rule_03a2da79ab3e_14 (e : Evidence) :
    (review check_03a2da79ab3e_14 e = .noneOccurred ↔
      check_03a2da79ab3e_14.prohibitions ≠ [] ∧ e.scope check_03a2da79ab3e_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_03a2da79ab3e_14.prohibitions, e.occurred s = .no) ∧
    (review check_03a2da79ab3e_14 e = .prohibitedSeen ↔
      check_03a2da79ab3e_14.prohibitions ≠ [] ∧ e.scope check_03a2da79ab3e_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_03a2da79ab3e_14.prohibitions, e.occurred s = .yes) :=
  outcomes check_03a2da79ab3e_14 e
example : tests check_03a2da79ab3e_14 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement
