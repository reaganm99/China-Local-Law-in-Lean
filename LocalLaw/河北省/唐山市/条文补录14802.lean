import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《唐山市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874aa3c3294
原文节选
第九条（节选）　在文物保护单位的保护范围内．不得兴建其他建筑工程。
单项禁止记录核对
-/
def check_c63d367dcba8_9 : Rule :=
  ⟨"在文物保护单位的保护范围内．", ["不得兴建其他建筑工程"]⟩
theorem rule_c63d367dcba8_9 (e : Evidence) :
    (review check_c63d367dcba8_9 e = .noneOccurred ↔
      check_c63d367dcba8_9.prohibitions ≠ [] ∧ e.scope check_c63d367dcba8_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c63d367dcba8_9.prohibitions, e.occurred s = .no) ∧
    (review check_c63d367dcba8_9 e = .prohibitedSeen ↔
      check_c63d367dcba8_9.prohibitions ≠ [] ∧ e.scope check_c63d367dcba8_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c63d367dcba8_9.prohibitions, e.occurred s = .yes) :=
  outcomes check_c63d367dcba8_9 e
example : tests check_c63d367dcba8_9 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
