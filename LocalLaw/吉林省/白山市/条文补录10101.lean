import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《白山市石人血泪山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef46272986d20
原文节选
第八条（节选）　经依法划定的保护范围和建设控制地带，非因法定事由、未经法定程序不得擅自更改。
单项禁止记录核对
-/
def check_97fb5d52596e_8 : Rule :=
  ⟨"经依法划定的保护范围和建设控制地带，非因法定事由、未经法定程序", ["不得擅自更改"]⟩
theorem rule_97fb5d52596e_8 (e : Evidence) :
    (review check_97fb5d52596e_8 e = .noneOccurred ↔
      check_97fb5d52596e_8.prohibitions ≠ [] ∧ e.scope check_97fb5d52596e_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_97fb5d52596e_8.prohibitions, e.occurred s = .no) ∧
    (review check_97fb5d52596e_8 e = .prohibitedSeen ↔
      check_97fb5d52596e_8.prohibitions ≠ [] ∧ e.scope check_97fb5d52596e_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_97fb5d52596e_8.prohibitions, e.occurred s = .yes) :=
  outcomes check_97fb5d52596e_8 e
example : tests check_97fb5d52596e_8 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
