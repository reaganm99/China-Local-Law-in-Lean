import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第三十条（节选）　年满十六周岁以上的未成年人驾驶电动自行车，不得载人。
单项禁止记录核对
-/
def check_dd769864939c_30 : Rule :=
  ⟨"年满十六周岁以上的未成年人驾驶电动自行车，", ["不得载人"]⟩
theorem rule_dd769864939c_30 (e : Evidence) :
    (review check_dd769864939c_30 e = .noneOccurred ↔
      check_dd769864939c_30.prohibitions ≠ [] ∧ e.scope check_dd769864939c_30.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_dd769864939c_30.prohibitions, e.occurred s = .no) ∧
    (review check_dd769864939c_30 e = .prohibitedSeen ↔
      check_dd769864939c_30.prohibitions ≠ [] ∧ e.scope check_dd769864939c_30.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_dd769864939c_30.prohibitions, e.occurred s = .yes) :=
  outcomes check_dd769864939c_30 e
example : tests check_dd769864939c_30 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
