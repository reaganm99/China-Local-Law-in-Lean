import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第二十一条（节选）　探矿权人、采矿权人必须遵守法律、法规，接受自然资源主管部门的监督管理，如实报告并提供有关资料，不得拒绝。
对应履行行为与禁止行为
-/
def check_c3bf56cf6a9a_21 : Rule :=
  ⟨"探矿权人、采矿权人", "遵守法律、法规，接受自然资源主管部门的监督管理，如实报告并提供有关资料", "拒绝"⟩
theorem rule_c3bf56cf6a9a_21 (e : Evidence) :
    (review check_c3bf56cf6a9a_21 e = .bothMet ↔
      e.scope check_c3bf56cf6a9a_21.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c3bf56cf6a9a_21.required = .yes ∧ e.occurred check_c3bf56cf6a9a_21.forbidden = .no) ∧
    (review check_c3bf56cf6a9a_21 e = .bothFailed ↔
      e.scope check_c3bf56cf6a9a_21.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c3bf56cf6a9a_21.required = .no ∧ e.occurred check_c3bf56cf6a9a_21.forbidden = .yes) :=
  outcomes check_c3bf56cf6a9a_21 e
example : tests check_c3bf56cf6a9a_21 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
