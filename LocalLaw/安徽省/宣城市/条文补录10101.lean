import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《宣城市青弋江灌区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282180936347
原文节选
第二十三条（节选）　任何单位和个人不得拦截和抢占灌区水源，不得擅自放水，不得扰乱供水秩序。
并列禁止记录核对
-/
def check_0ce4f9a2b610_23 : Rule :=
  ⟨"任何单位和个人", ["不得拦截和抢占灌区水源", "不得擅自放水", "不得扰乱供水秩序"]⟩
theorem rule_0ce4f9a2b610_23 (e : Evidence) :
    (review check_0ce4f9a2b610_23 e = .noneOccurred ↔
      check_0ce4f9a2b610_23.prohibitions ≠ [] ∧ e.scope check_0ce4f9a2b610_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0ce4f9a2b610_23.prohibitions, e.occurred s = .no) ∧
    (review check_0ce4f9a2b610_23 e = .prohibitedSeen ↔
      check_0ce4f9a2b610_23.prohibitions ≠ [] ∧ e.scope check_0ce4f9a2b610_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0ce4f9a2b610_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_0ce4f9a2b610_23 e
example : tests check_0ce4f9a2b610_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement
