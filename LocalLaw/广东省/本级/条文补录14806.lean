import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
原文节选
第二十九条（节选）　定置作业、采捕小贝类作业以及潜捕作业，不得跨县生产。
单项禁止记录核对
-/
def check_47305c5ca850_29 : Rule :=
  ⟨"定置作业、采捕小贝类作业以及潜捕作业，", ["不得跨县生产"]⟩
theorem rule_47305c5ca850_29 (e : Evidence) :
    (review check_47305c5ca850_29 e = .noneOccurred ↔
      check_47305c5ca850_29.prohibitions ≠ [] ∧ e.scope check_47305c5ca850_29.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_47305c5ca850_29.prohibitions, e.occurred s = .no) ∧
    (review check_47305c5ca850_29 e = .prohibitedSeen ↔
      check_47305c5ca850_29.prohibitions ≠ [] ∧ e.scope check_47305c5ca850_29.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_47305c5ca850_29.prohibitions, e.occurred s = .yes) :=
  outcomes check_47305c5ca850_29 e
example : tests check_47305c5ca850_29 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
