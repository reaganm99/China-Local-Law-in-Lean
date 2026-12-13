import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《天津市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a
原文节选
第九条（节选）　电力设施受国家保护，禁止任何单位或者个人从事危害电力设施的行为。
单项禁止记录核对
-/
def check_42d4e63e4bc2_9 : Rule :=
  ⟨"电力设施受国家保护，", ["禁止任何单位或者个人从事危害电力设施的行为"]⟩
theorem rule_42d4e63e4bc2_9 (e : Evidence) :
    (review check_42d4e63e4bc2_9 e = .noneOccurred ↔
      check_42d4e63e4bc2_9.prohibitions ≠ [] ∧ e.scope check_42d4e63e4bc2_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_42d4e63e4bc2_9.prohibitions, e.occurred s = .no) ∧
    (review check_42d4e63e4bc2_9 e = .prohibitedSeen ↔
      check_42d4e63e4bc2_9.prohibitions ≠ [] ∧ e.scope check_42d4e63e4bc2_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_42d4e63e4bc2_9.prohibitions, e.occurred s = .yes) :=
  outcomes check_42d4e63e4bc2_9 e
example : tests check_42d4e63e4bc2_9 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
