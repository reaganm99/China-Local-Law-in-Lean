import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第十九条（节选）　长江干流江苏段和省规定的禁渔区在禁渔期内禁止捕捞。
单项禁止记录核对
-/
def check_9467bd115ba2_19 : Rule :=
  ⟨"长江干流江苏段和省规定的禁渔区在禁渔期内", ["禁止捕捞"]⟩
theorem rule_9467bd115ba2_19 (e : Evidence) :
    (review check_9467bd115ba2_19 e = .noneOccurred ↔
      check_9467bd115ba2_19.prohibitions ≠ [] ∧ e.scope check_9467bd115ba2_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9467bd115ba2_19.prohibitions, e.occurred s = .no) ∧
    (review check_9467bd115ba2_19 e = .prohibitedSeen ↔
      check_9467bd115ba2_19.prohibitions ≠ [] ∧ e.scope check_9467bd115ba2_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9467bd115ba2_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_9467bd115ba2_19 e
example : tests check_9467bd115ba2_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
