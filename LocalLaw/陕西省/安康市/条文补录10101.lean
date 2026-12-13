import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第十七条（节选）　任何单位和个人不得擅自迁移、拆除，不得擅自改变主体结构和外观，不得危害其安全。
并列禁止记录核对
-/
def check_279066df337a_17 : Rule :=
  ⟨"任何单位和个人", ["不得擅自迁移、拆除", "不得擅自改变主体结构和外观", "不得危害其安全"]⟩
theorem rule_279066df337a_17 (e : Evidence) :
    (review check_279066df337a_17 e = .noneOccurred ↔
      check_279066df337a_17.prohibitions ≠ [] ∧ e.scope check_279066df337a_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_279066df337a_17.prohibitions, e.occurred s = .no) ∧
    (review check_279066df337a_17 e = .prohibitedSeen ↔
      check_279066df337a_17.prohibitions ≠ [] ∧ e.scope check_279066df337a_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_279066df337a_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_279066df337a_17 e
example : tests check_279066df337a_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement
