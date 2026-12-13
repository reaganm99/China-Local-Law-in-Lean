import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《南京市森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e456512358
原文节选
第十四条（节选）　森林防火戒严期内，在戒严区禁止一切野外用火行为。
单项禁止记录核对
-/
def check_70f6535ed6b5_14 : Rule :=
  ⟨"森林防火戒严期内，在戒严区", ["禁止一切野外用火行为"]⟩
theorem rule_70f6535ed6b5_14 (e : Evidence) :
    (review check_70f6535ed6b5_14 e = .noneOccurred ↔
      check_70f6535ed6b5_14.prohibitions ≠ [] ∧ e.scope check_70f6535ed6b5_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_70f6535ed6b5_14.prohibitions, e.occurred s = .no) ∧
    (review check_70f6535ed6b5_14 e = .prohibitedSeen ↔
      check_70f6535ed6b5_14.prohibitions ≠ [] ∧ e.scope check_70f6535ed6b5_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_70f6535ed6b5_14.prohibitions, e.occurred s = .yes) :=
  outcomes check_70f6535ed6b5_14 e
example : tests check_70f6535ed6b5_14 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
