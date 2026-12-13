import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《九江市城市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4
原文节选
第十六条（节选）　环湖绿化范围内除生态绿道及附属公共设施和景观外，禁止建设其他建筑物、构筑物。
单项禁止记录核对
-/
def check_a29c84314523_16 : Rule :=
  ⟨"环湖绿化范围内除生态绿道及附属公共设施和景观外，", ["禁止建设其他建筑物、构筑物"]⟩
theorem rule_a29c84314523_16 (e : Evidence) :
    (review check_a29c84314523_16 e = .noneOccurred ↔
      check_a29c84314523_16.prohibitions ≠ [] ∧ e.scope check_a29c84314523_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a29c84314523_16.prohibitions, e.occurred s = .no) ∧
    (review check_a29c84314523_16 e = .prohibitedSeen ↔
      check_a29c84314523_16.prohibitions ≠ [] ∧ e.scope check_a29c84314523_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a29c84314523_16.prohibitions, e.occurred s = .yes) :=
  outcomes check_a29c84314523_16 e
example : tests check_a29c84314523_16 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
