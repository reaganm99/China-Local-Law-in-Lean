import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《吉安市“井冈山”农产品区域公用品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd0da62ef1834
原文节选
第九条（节选）　授权认定不得收取任何费用。
单项禁止记录核对
-/
def check_f1694e5fcd24_9 : Rule :=
  ⟨"授权认定", ["不得收取任何费用"]⟩
theorem rule_f1694e5fcd24_9 (e : Evidence) :
    (review check_f1694e5fcd24_9 e = .noneOccurred ↔
      check_f1694e5fcd24_9.prohibitions ≠ [] ∧ e.scope check_f1694e5fcd24_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f1694e5fcd24_9.prohibitions, e.occurred s = .no) ∧
    (review check_f1694e5fcd24_9 e = .prohibitedSeen ↔
      check_f1694e5fcd24_9.prohibitions ≠ [] ∧ e.scope check_f1694e5fcd24_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f1694e5fcd24_9.prohibitions, e.occurred s = .yes) :=
  outcomes check_f1694e5fcd24_9 e
example : tests check_f1694e5fcd24_9 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
