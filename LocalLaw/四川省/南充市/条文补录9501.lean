import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第四十八条（节选）　南充历史文化街区应当保持传统格局、历史风貌和空间尺度，不得损害历史文化遗产的真实性和完整性。
对应履行行为与禁止行为
-/
def check_cff42ec3936d_48 : Rule :=
  ⟨"南充历史文化街区", "保持传统格局、历史风貌和空间尺度", "损害历史文化遗产的真实性和完整性"⟩
theorem rule_cff42ec3936d_48 (e : Evidence) :
    (review check_cff42ec3936d_48 e = .bothMet ↔
      e.scope check_cff42ec3936d_48.context = .yes ∧ e.linked = .yes ∧
      e.performed check_cff42ec3936d_48.required = .yes ∧ e.occurred check_cff42ec3936d_48.forbidden = .no) ∧
    (review check_cff42ec3936d_48 e = .bothFailed ↔
      e.scope check_cff42ec3936d_48.context = .yes ∧ e.linked = .yes ∧
      e.performed check_cff42ec3936d_48.required = .no ∧ e.occurred check_cff42ec3936d_48.forbidden = .yes) :=
  outcomes check_cff42ec3936d_48 e
example : tests check_cff42ec3936d_48 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
