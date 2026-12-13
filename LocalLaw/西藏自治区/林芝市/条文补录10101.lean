import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《林芝市生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e
原文节选
第二十三条（节选）　管护人员包括专业管护员、护林组长、村级护林员，专业管护员与护林组长不得由同一人兼任。
单项禁止记录核对
-/
def check_f5e18b26812c_23 : Rule :=
  ⟨"管护人员包括专业管护员、护林组长、村级护林员，专业管护员与护林组长", ["不得由同一人兼任"]⟩
theorem rule_f5e18b26812c_23 (e : Evidence) :
    (review check_f5e18b26812c_23 e = .noneOccurred ↔
      check_f5e18b26812c_23.prohibitions ≠ [] ∧ e.scope check_f5e18b26812c_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f5e18b26812c_23.prohibitions, e.occurred s = .no) ∧
    (review check_f5e18b26812c_23 e = .prohibitedSeen ↔
      check_f5e18b26812c_23.prohibitions ≠ [] ∧ e.scope check_f5e18b26812c_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f5e18b26812c_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_f5e18b26812c_23 e
example : tests check_f5e18b26812c_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
