import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《许昌市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
原文节选
第二十二条（节选）　政务服务工作人员应当严格执行首问负责制，履行解答、引导、办理等职责，不得以任何理由推诿、拒绝或者搪塞。
对应履行行为与禁止行为
-/
def check_c8ebe208d210_22 : Rule :=
  ⟨"政务服务工作人员", "严格执行首问负责制，履行解答、引导、办理等职责", "以任何理由推诿、拒绝或者搪塞"⟩
theorem rule_c8ebe208d210_22 (e : Evidence) :
    (review check_c8ebe208d210_22 e = .bothMet ↔
      e.scope check_c8ebe208d210_22.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c8ebe208d210_22.required = .yes ∧ e.occurred check_c8ebe208d210_22.forbidden = .no) ∧
    (review check_c8ebe208d210_22 e = .bothFailed ↔
      e.scope check_c8ebe208d210_22.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c8ebe208d210_22.required = .no ∧ e.occurred check_c8ebe208d210_22.forbidden = .yes) :=
  outcomes check_c8ebe208d210_22 e
example : tests check_c8ebe208d210_22 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
