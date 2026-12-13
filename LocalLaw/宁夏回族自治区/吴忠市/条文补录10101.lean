import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文节选
第十九条（节选）　在居民住宅区施划停车泊位不得减损公共绿化面积，不得妨碍通行、影响居民正常生活。
并列禁止记录核对
-/
def check_566527715ce2_19 : Rule :=
  ⟨"在居民住宅区施划停车泊位", ["不得减损公共绿化面积", "不得妨碍通行、影响居民正常生活"]⟩
theorem rule_566527715ce2_19 (e : Evidence) :
    (review check_566527715ce2_19 e = .noneOccurred ↔
      check_566527715ce2_19.prohibitions ≠ [] ∧ e.scope check_566527715ce2_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_566527715ce2_19.prohibitions, e.occurred s = .no) ∧
    (review check_566527715ce2_19 e = .prohibitedSeen ↔
      check_566527715ce2_19.prohibitions ≠ [] ∧ e.scope check_566527715ce2_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_566527715ce2_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_566527715ce2_19 e
example : tests check_566527715ce2_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement
