import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文节选
第三十一条（节选）　市管理专利工作的部门查处专利违法行为，有关单位和个人应当协助、配合，如实反映情况，不得拒绝、阻挠。
对应履行行为与禁止行为
-/
def check_511dfeb2afa4_31 : Rule :=
  ⟨"市管理专利工作的部门查处专利违法行为，有关单位和个人", "协助、配合，如实反映情况", "拒绝、阻挠"⟩
theorem rule_511dfeb2afa4_31 (e : Evidence) :
    (review check_511dfeb2afa4_31 e = .bothMet ↔
      e.scope check_511dfeb2afa4_31.context = .yes ∧ e.linked = .yes ∧
      e.performed check_511dfeb2afa4_31.required = .yes ∧ e.occurred check_511dfeb2afa4_31.forbidden = .no) ∧
    (review check_511dfeb2afa4_31 e = .bothFailed ↔
      e.scope check_511dfeb2afa4_31.context = .yes ∧ e.linked = .yes ∧
      e.performed check_511dfeb2afa4_31.required = .no ∧ e.occurred check_511dfeb2afa4_31.forbidden = .yes) :=
  outcomes check_511dfeb2afa4_31 e
example : tests check_511dfeb2afa4_31 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
