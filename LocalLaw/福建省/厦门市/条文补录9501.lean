import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第十三条（节选）　从事客运的船舶应当在显著位置标明乘客定额，并不得在客舱及人员通道堆放货物。
对应履行行为与禁止行为
-/
def check_476dde04e2fc_13 : Rule :=
  ⟨"从事客运的船舶", "在显著位置标明乘客定额", "在客舱及人员通道堆放货物"⟩
theorem rule_476dde04e2fc_13 (e : Evidence) :
    (review check_476dde04e2fc_13 e = .bothMet ↔
      e.scope check_476dde04e2fc_13.context = .yes ∧ e.linked = .yes ∧
      e.performed check_476dde04e2fc_13.required = .yes ∧ e.occurred check_476dde04e2fc_13.forbidden = .no) ∧
    (review check_476dde04e2fc_13 e = .bothFailed ↔
      e.scope check_476dde04e2fc_13.context = .yes ∧ e.linked = .yes ∧
      e.performed check_476dde04e2fc_13.required = .no ∧ e.occurred check_476dde04e2fc_13.forbidden = .yes) :=
  outcomes check_476dde04e2fc_13 e
example : tests check_476dde04e2fc_13 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文节选
第十六条（节选）　选聘和解聘物业服务企业以及决定物业服务合同期限，应当由业主大会按照法定要求表决通过，不得授权业主委员会决定。
对应履行行为与禁止行为
-/
def check_19c266686d9d_16 : Rule :=
  ⟨"选聘和解聘物业服务企业以及决定物业服务合同期限，", "由业主大会按照法定要求表决通过", "授权业主委员会决定"⟩
theorem rule_19c266686d9d_16 (e : Evidence) :
    (review check_19c266686d9d_16 e = .bothMet ↔
      e.scope check_19c266686d9d_16.context = .yes ∧ e.linked = .yes ∧
      e.performed check_19c266686d9d_16.required = .yes ∧ e.occurred check_19c266686d9d_16.forbidden = .no) ∧
    (review check_19c266686d9d_16 e = .bothFailed ↔
      e.scope check_19c266686d9d_16.context = .yes ∧ e.linked = .yes ∧
      e.performed check_19c266686d9d_16.required = .no ∧ e.occurred check_19c266686d9d_16.forbidden = .yes) :=
  outcomes check_19c266686d9d_16 e
example : tests check_19c266686d9d_16 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
