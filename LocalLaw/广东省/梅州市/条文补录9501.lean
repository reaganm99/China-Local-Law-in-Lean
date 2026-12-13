import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第三十八条（节选）　饲养信鸽的，应当遵守体育主管部门、民航管理部门的有关规定，不得影响市容和环境卫生。
对应履行行为与禁止行为
-/
def check_e4f9fb83b21e_38 : Rule :=
  ⟨"饲养信鸽的，", "遵守体育主管部门、民航管理部门的有关规定", "影响市容和环境卫生"⟩
theorem rule_e4f9fb83b21e_38 (e : Evidence) :
    (review check_e4f9fb83b21e_38 e = .bothMet ↔
      e.scope check_e4f9fb83b21e_38.context = .yes ∧ e.linked = .yes ∧
      e.performed check_e4f9fb83b21e_38.required = .yes ∧ e.occurred check_e4f9fb83b21e_38.forbidden = .no) ∧
    (review check_e4f9fb83b21e_38 e = .bothFailed ↔
      e.scope check_e4f9fb83b21e_38.context = .yes ∧ e.linked = .yes ∧
      e.performed check_e4f9fb83b21e_38.required = .no ∧ e.occurred check_e4f9fb83b21e_38.forbidden = .yes) :=
  outcomes check_e4f9fb83b21e_38 e
example : tests check_e4f9fb83b21e_38 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第二十八条（节选）　修缮维护应当遵循不改变原状、不破坏历史风貌、最小干预的要求，不得损毁及擅自改变主体结构及其附属设施。
对应履行行为与禁止行为
-/
def check_dc5c40e35aa3_28 : Rule :=
  ⟨"修缮维护", "遵循不改变原状、不破坏历史风貌、最小干预的要求", "损毁及擅自改变主体结构及其附属设施"⟩
theorem rule_dc5c40e35aa3_28 (e : Evidence) :
    (review check_dc5c40e35aa3_28 e = .bothMet ↔
      e.scope check_dc5c40e35aa3_28.context = .yes ∧ e.linked = .yes ∧
      e.performed check_dc5c40e35aa3_28.required = .yes ∧ e.occurred check_dc5c40e35aa3_28.forbidden = .no) ∧
    (review check_dc5c40e35aa3_28 e = .bothFailed ↔
      e.scope check_dc5c40e35aa3_28.context = .yes ∧ e.linked = .yes ∧
      e.performed check_dc5c40e35aa3_28.required = .no ∧ e.occurred check_dc5c40e35aa3_28.forbidden = .yes) :=
  outcomes check_dc5c40e35aa3_28 e
example : tests check_dc5c40e35aa3_28 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
