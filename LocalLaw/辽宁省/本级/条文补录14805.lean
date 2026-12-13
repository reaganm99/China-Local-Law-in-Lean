import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第六条（节选）　非渔业生产单位和个人，不得新造、购置渔船用于近海捕捞生产。
单项禁止记录核对
-/
def check_4b4d8eff6f11_6 : Rule :=
  ⟨"非渔业生产单位和个人，", ["不得新造、购置渔船用于近海捕捞生产"]⟩
theorem rule_4b4d8eff6f11_6 (e : Evidence) :
    (review check_4b4d8eff6f11_6 e = .noneOccurred ↔
      check_4b4d8eff6f11_6.prohibitions ≠ [] ∧ e.scope check_4b4d8eff6f11_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4b4d8eff6f11_6.prohibitions, e.occurred s = .no) ∧
    (review check_4b4d8eff6f11_6 e = .prohibitedSeen ↔
      check_4b4d8eff6f11_6.prohibitions ≠ [] ∧ e.scope check_4b4d8eff6f11_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4b4d8eff6f11_6.prohibitions, e.occurred s = .yes) :=
  outcomes check_4b4d8eff6f11_6 e
example : tests check_4b4d8eff6f11_6 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
