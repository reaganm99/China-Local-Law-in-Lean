import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《遵义市农村公路管理养护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0
原文节选
第十七条（节选）　铁轮车、履带车和其他可能损害农村公路路面的机具不得在农村公路上行驶。
单项禁止记录核对
-/
def check_be816bd445be_17 : Rule :=
  ⟨"铁轮车、履带车和其他可能损害农村公路路面的机具", ["不得在农村公路上行驶"]⟩
theorem rule_be816bd445be_17 (e : Evidence) :
    (review check_be816bd445be_17 e = .noneOccurred ↔
      check_be816bd445be_17.prohibitions ≠ [] ∧ e.scope check_be816bd445be_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_be816bd445be_17.prohibitions, e.occurred s = .no) ∧
    (review check_be816bd445be_17 e = .prohibitedSeen ↔
      check_be816bd445be_17.prohibitions ≠ [] ∧ e.scope check_be816bd445be_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_be816bd445be_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_be816bd445be_17 e
example : tests check_be816bd445be_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
