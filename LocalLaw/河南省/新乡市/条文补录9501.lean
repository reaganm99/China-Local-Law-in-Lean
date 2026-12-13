import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《新乡市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a
原文节选
第二十九条（节选）　利用不可移动文物，应当坚持社会效益优先，遵守不改变文物原状的原则，负责保护文物安全，不得损毁、改建、添建或者拆除不可移动文物。
对应履行行为与禁止行为
-/
def check_0b76e1a64b9a_29 : Rule :=
  ⟨"利用不可移动文物，", "坚持社会效益优先，遵守不改变文物原状的原则，负责保护文物安全", "损毁、改建、添建或者拆除不可移动文物"⟩
theorem rule_0b76e1a64b9a_29 (e : Evidence) :
    (review check_0b76e1a64b9a_29 e = .bothMet ↔
      e.scope check_0b76e1a64b9a_29.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0b76e1a64b9a_29.required = .yes ∧ e.occurred check_0b76e1a64b9a_29.forbidden = .no) ∧
    (review check_0b76e1a64b9a_29 e = .bothFailed ↔
      e.scope check_0b76e1a64b9a_29.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0b76e1a64b9a_29.required = .no ∧ e.occurred check_0b76e1a64b9a_29.forbidden = .yes) :=
  outcomes check_0b76e1a64b9a_29 e
example : tests check_0b76e1a64b9a_29 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
