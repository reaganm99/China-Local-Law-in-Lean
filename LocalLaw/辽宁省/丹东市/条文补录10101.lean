import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第三条（节选）　经依法批准的城乡规划，是城乡建设和规划管理的依据，未经法定程序不得修改。
单项禁止记录核对
-/
def check_afed4ad3c930_3 : Rule :=
  ⟨"经依法批准的城乡规划，是城乡建设和规划管理的依据，未经法定程序", ["不得修改"]⟩
theorem rule_afed4ad3c930_3 (e : Evidence) :
    (review check_afed4ad3c930_3 e = .noneOccurred ↔
      check_afed4ad3c930_3.prohibitions ≠ [] ∧ e.scope check_afed4ad3c930_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_afed4ad3c930_3.prohibitions, e.occurred s = .no) ∧
    (review check_afed4ad3c930_3 e = .prohibitedSeen ↔
      check_afed4ad3c930_3.prohibitions ≠ [] ∧ e.scope check_afed4ad3c930_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_afed4ad3c930_3.prohibitions, e.occurred s = .yes) :=
  outcomes check_afed4ad3c930_3 e
example : tests check_afed4ad3c930_3 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
