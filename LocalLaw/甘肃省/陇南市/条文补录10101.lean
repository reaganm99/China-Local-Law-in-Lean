import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文节选
第十一条（节选）　业主行使权利不得危及物业的安全，不得损害其他业主的合法权益。
并列禁止记录核对
-/
def check_7c74d41aef51_11 : Rule :=
  ⟨"业主行使权利", ["不得危及物业的安全", "不得损害其他业主的合法权益"]⟩
theorem rule_7c74d41aef51_11 (e : Evidence) :
    (review check_7c74d41aef51_11 e = .noneOccurred ↔
      check_7c74d41aef51_11.prohibitions ≠ [] ∧ e.scope check_7c74d41aef51_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7c74d41aef51_11.prohibitions, e.occurred s = .no) ∧
    (review check_7c74d41aef51_11 e = .prohibitedSeen ↔
      check_7c74d41aef51_11.prohibitions ≠ [] ∧ e.scope check_7c74d41aef51_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7c74d41aef51_11.prohibitions, e.occurred s = .yes) :=
  outcomes check_7c74d41aef51_11 e
example : tests check_7c74d41aef51_11 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement
