import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第二十四条（节选）　城市供水设施用地受法律保护，不得非法侵占或者擅自改变用途。
单项禁止记录核对
-/
def check_b2664fadfd5f_24 : Rule :=
  ⟨"城市供水设施用地受法律保护，", ["不得非法侵占或者擅自改变用途"]⟩
theorem rule_b2664fadfd5f_24 (e : Evidence) :
    (review check_b2664fadfd5f_24 e = .noneOccurred ↔
      check_b2664fadfd5f_24.prohibitions ≠ [] ∧ e.scope check_b2664fadfd5f_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b2664fadfd5f_24.prohibitions, e.occurred s = .no) ∧
    (review check_b2664fadfd5f_24 e = .prohibitedSeen ↔
      check_b2664fadfd5f_24.prohibitions ≠ [] ∧ e.scope check_b2664fadfd5f_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b2664fadfd5f_24.prohibitions, e.occurred s = .yes) :=
  outcomes check_b2664fadfd5f_24 e
example : tests check_b2664fadfd5f_24 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
