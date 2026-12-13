import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《江西省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286de72c2c2d
原文节选
第十七条（节选）　市场开办者在其开办的市场内从事商品交易活动，不得利用其经营服务的有利条件与其他经营者进行不正当竞争。
单项禁止记录核对
-/
def check_7380a93e5b7d_17 : Rule :=
  ⟨"市场开办者在其开办的市场内从事商品交易活动，", ["不得利用其经营服务的有利条件与其他经营者进行不正当竞争"]⟩
theorem rule_7380a93e5b7d_17 (e : Evidence) :
    (review check_7380a93e5b7d_17 e = .noneOccurred ↔
      check_7380a93e5b7d_17.prohibitions ≠ [] ∧ e.scope check_7380a93e5b7d_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7380a93e5b7d_17.prohibitions, e.occurred s = .no) ∧
    (review check_7380a93e5b7d_17 e = .prohibitedSeen ↔
      check_7380a93e5b7d_17.prohibitions ≠ [] ∧ e.scope check_7380a93e5b7d_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7380a93e5b7d_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_7380a93e5b7d_17 e
example : tests check_7380a93e5b7d_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
