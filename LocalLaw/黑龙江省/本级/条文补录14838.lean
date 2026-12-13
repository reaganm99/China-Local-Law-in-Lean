import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《黑龙江省农村合作经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd42440d69
原文节选
第六条（节选）　承包合同一经依法订立，即具有法律效力，合同当事双方必须严格履行，非经合同双方同意，不得变更或解除。
对应履行行为与禁止行为
-/
def check_0df572eb6a0a_6 : Rule :=
  ⟨"承包合同一经依法订立，即具有法律效力，合同当事双方", "严格履行，非经合同双方同意", "变更或解除"⟩
theorem rule_0df572eb6a0a_6 (e : Evidence) :
    (review check_0df572eb6a0a_6 e = .bothMet ↔
      e.scope check_0df572eb6a0a_6.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0df572eb6a0a_6.required = .yes ∧ e.occurred check_0df572eb6a0a_6.forbidden = .no) ∧
    (review check_0df572eb6a0a_6 e = .bothFailed ↔
      e.scope check_0df572eb6a0a_6.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0df572eb6a0a_6.required = .no ∧ e.occurred check_0df572eb6a0a_6.forbidden = .yes) :=
  outcomes check_0df572eb6a0a_6 e
example : tests check_0df572eb6a0a_6 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第三十四条（节选）　过期未领取用血互助金的不再返还，应当将此款用于发展输血事业，不得挪作他用。
对应履行行为与禁止行为
-/
def check_0bad8bc0616e_34 : Rule :=
  ⟨"过期未领取用血互助金的不再返还，", "将此款用于发展输血事业", "挪作他用"⟩
theorem rule_0bad8bc0616e_34 (e : Evidence) :
    (review check_0bad8bc0616e_34 e = .bothMet ↔
      e.scope check_0bad8bc0616e_34.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0bad8bc0616e_34.required = .yes ∧ e.occurred check_0bad8bc0616e_34.forbidden = .no) ∧
    (review check_0bad8bc0616e_34 e = .bothFailed ↔
      e.scope check_0bad8bc0616e_34.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0bad8bc0616e_34.required = .no ∧ e.occurred check_0bad8bc0616e_34.forbidden = .yes) :=
  outcomes check_0bad8bc0616e_34 e
example : tests check_0bad8bc0616e_34 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
