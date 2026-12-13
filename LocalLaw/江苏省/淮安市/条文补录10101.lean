import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文节选
第十八条（节选）　招标投标代理机构除收取招标代理服务费外，不得收取材料费等其他费用。
单项禁止记录核对
-/
def check_86e46b5115c1_18 : Rule :=
  ⟨"招标投标代理机构除收取招标代理服务费外，", ["不得收取材料费等其他费用"]⟩
theorem rule_86e46b5115c1_18 (e : Evidence) :
    (review check_86e46b5115c1_18 e = .noneOccurred ↔
      check_86e46b5115c1_18.prohibitions ≠ [] ∧ e.scope check_86e46b5115c1_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_86e46b5115c1_18.prohibitions, e.occurred s = .no) ∧
    (review check_86e46b5115c1_18 e = .prohibitedSeen ↔
      check_86e46b5115c1_18.prohibitions ≠ [] ∧ e.scope check_86e46b5115c1_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_86e46b5115c1_18.prohibitions, e.occurred s = .yes) :=
  outcomes check_86e46b5115c1_18 e
example : tests check_86e46b5115c1_18 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
