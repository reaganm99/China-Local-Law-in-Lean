import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文节选
第九条（节选）　在燃气发展规划确定的燃气管网覆盖范围内的住宅小区、保障性住房、工业园区和其他需要使用燃气的建设项目，不得建设小区气化站、瓶组站。
单项禁止记录核对
-/
def check_0193af348d4b_9 : Rule :=
  ⟨"在燃气发展规划确定的燃气管网覆盖范围内的住宅小区、保障性住房、工业园区和其他需要使用燃气的建设项目，", ["不得建设小区气化站、瓶组站"]⟩
theorem rule_0193af348d4b_9 (e : Evidence) :
    (review check_0193af348d4b_9 e = .noneOccurred ↔
      check_0193af348d4b_9.prohibitions ≠ [] ∧ e.scope check_0193af348d4b_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0193af348d4b_9.prohibitions, e.occurred s = .no) ∧
    (review check_0193af348d4b_9 e = .prohibitedSeen ↔
      check_0193af348d4b_9.prohibitions ≠ [] ∧ e.scope check_0193af348d4b_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0193af348d4b_9.prohibitions, e.occurred s = .yes) :=
  outcomes check_0193af348d4b_9 e
example : tests check_0193af348d4b_9 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
