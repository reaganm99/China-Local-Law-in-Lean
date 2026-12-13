import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第八条（节选）　经依法批准的城乡规划，是城乡规划和建设管理的依据，未经法定程序不得修改。
单项禁止记录核对
-/
def check_4e29d5ce8ad7_8 : Rule :=
  ⟨"经依法批准的城乡规划，是城乡规划和建设管理的依据，未经法定程序", ["不得修改"]⟩
theorem rule_4e29d5ce8ad7_8 (e : Evidence) :
    (review check_4e29d5ce8ad7_8 e = .noneOccurred ↔
      check_4e29d5ce8ad7_8.prohibitions ≠ [] ∧ e.scope check_4e29d5ce8ad7_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4e29d5ce8ad7_8.prohibitions, e.occurred s = .no) ∧
    (review check_4e29d5ce8ad7_8 e = .prohibitedSeen ↔
      check_4e29d5ce8ad7_8.prohibitions ≠ [] ∧ e.scope check_4e29d5ce8ad7_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4e29d5ce8ad7_8.prohibitions, e.occurred s = .yes) :=
  outcomes check_4e29d5ce8ad7_8 e
example : tests check_4e29d5ce8ad7_8 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
