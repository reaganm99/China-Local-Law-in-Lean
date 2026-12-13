import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第二十九条（节选）　核心区、缓冲区禁止引进、放生外来物种。
单项禁止记录核对
-/
def check_6c24c17b7428_29 : Rule :=
  ⟨"核心区、缓冲区", ["禁止引进、放生外来物种"]⟩
theorem rule_6c24c17b7428_29 (e : Evidence) :
    (review check_6c24c17b7428_29 e = .noneOccurred ↔
      check_6c24c17b7428_29.prohibitions ≠ [] ∧ e.scope check_6c24c17b7428_29.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6c24c17b7428_29.prohibitions, e.occurred s = .no) ∧
    (review check_6c24c17b7428_29 e = .prohibitedSeen ↔
      check_6c24c17b7428_29.prohibitions ≠ [] ∧ e.scope check_6c24c17b7428_29.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6c24c17b7428_29.prohibitions, e.occurred s = .yes) :=
  outcomes check_6c24c17b7428_29 e
example : tests check_6c24c17b7428_29 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
