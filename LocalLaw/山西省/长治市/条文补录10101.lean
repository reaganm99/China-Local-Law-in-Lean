import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第十八条（节选）　按照国土空间规划确定的生活垃圾收集、处理设施用地，未经法定程序，不得改变用途。
单项禁止记录核对
-/
def check_49cfae28f287_18 : Rule :=
  ⟨"按照国土空间规划确定的生活垃圾收集、处理设施用地，未经法定程序，", ["不得改变用途"]⟩
theorem rule_49cfae28f287_18 (e : Evidence) :
    (review check_49cfae28f287_18 e = .noneOccurred ↔
      check_49cfae28f287_18.prohibitions ≠ [] ∧ e.scope check_49cfae28f287_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_49cfae28f287_18.prohibitions, e.occurred s = .no) ∧
    (review check_49cfae28f287_18 e = .prohibitedSeen ↔
      check_49cfae28f287_18.prohibitions ≠ [] ∧ e.scope check_49cfae28f287_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_49cfae28f287_18.prohibitions, e.occurred s = .yes) :=
  outcomes check_49cfae28f287_18 e
example : tests check_49cfae28f287_18 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
