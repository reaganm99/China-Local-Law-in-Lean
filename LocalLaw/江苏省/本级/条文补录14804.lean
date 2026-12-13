import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《江苏省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b
原文节选
第七条（节选）　经营者不得在明知或者应知商品或者其包装上有虚假质量表示的情况下，仍销售该商品。
单项禁止记录核对
-/
def check_25d9b6c42f86_7 : Rule :=
  ⟨"经营者", ["不得在明知或者应知商品或者其包装上有虚假质量表示的情况下，仍销售该商品"]⟩
theorem rule_25d9b6c42f86_7 (e : Evidence) :
    (review check_25d9b6c42f86_7 e = .noneOccurred ↔
      check_25d9b6c42f86_7.prohibitions ≠ [] ∧ e.scope check_25d9b6c42f86_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_25d9b6c42f86_7.prohibitions, e.occurred s = .no) ∧
    (review check_25d9b6c42f86_7 e = .prohibitedSeen ↔
      check_25d9b6c42f86_7.prohibitions ≠ [] ∧ e.scope check_25d9b6c42f86_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_25d9b6c42f86_7.prohibitions, e.occurred s = .yes) :=
  outcomes check_25d9b6c42f86_7 e
example : tests check_25d9b6c42f86_7 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
