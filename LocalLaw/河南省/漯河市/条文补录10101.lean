import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第十九条（节选）　经审定的修建性详细规划、建设工程设计方案总平面图不得擅自修改。
单项禁止记录核对
-/
def check_a828623c4362_19 : Rule :=
  ⟨"经审定的修建性详细规划、建设工程设计方案总平面图", ["不得擅自修改"]⟩
theorem rule_a828623c4362_19 (e : Evidence) :
    (review check_a828623c4362_19 e = .noneOccurred ↔
      check_a828623c4362_19.prohibitions ≠ [] ∧ e.scope check_a828623c4362_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a828623c4362_19.prohibitions, e.occurred s = .no) ∧
    (review check_a828623c4362_19 e = .prohibitedSeen ↔
      check_a828623c4362_19.prohibitions ≠ [] ∧ e.scope check_a828623c4362_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a828623c4362_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_a828623c4362_19 e
example : tests check_a828623c4362_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
