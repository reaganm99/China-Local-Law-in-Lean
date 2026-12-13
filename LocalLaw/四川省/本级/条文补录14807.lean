import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第五十四条（节选）　在乡、村规划区外不得进行本条例所规定的建设。
单项禁止记录核对
-/
def check_8797dac80494_54 : Rule :=
  ⟨"在乡、村规划区外", ["不得进行本条例所规定的建设"]⟩
theorem rule_8797dac80494_54 (e : Evidence) :
    (review check_8797dac80494_54 e = .noneOccurred ↔
      check_8797dac80494_54.prohibitions ≠ [] ∧ e.scope check_8797dac80494_54.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8797dac80494_54.prohibitions, e.occurred s = .no) ∧
    (review check_8797dac80494_54 e = .prohibitedSeen ↔
      check_8797dac80494_54.prohibitions ≠ [] ∧ e.scope check_8797dac80494_54.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8797dac80494_54.prohibitions, e.occurred s = .yes) :=
  outcomes check_8797dac80494_54 e
example : tests check_8797dac80494_54 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
