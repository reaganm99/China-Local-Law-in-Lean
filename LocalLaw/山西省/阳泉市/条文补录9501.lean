import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第三十条（节选）　接送幼儿园儿童和小学、中学学生的机动车，应当在校园门口靠道路右侧单排临时停车，即停即走，不得影响道路通行。
对应履行行为与禁止行为
-/
def check_aaa2613985c0_30 : Rule :=
  ⟨"接送幼儿园儿童和小学、中学学生的机动车，", "在校园门口靠道路右侧单排临时停车，即停即走", "影响道路通行"⟩
theorem rule_aaa2613985c0_30 (e : Evidence) :
    (review check_aaa2613985c0_30 e = .bothMet ↔
      e.scope check_aaa2613985c0_30.context = .yes ∧ e.linked = .yes ∧
      e.performed check_aaa2613985c0_30.required = .yes ∧ e.occurred check_aaa2613985c0_30.forbidden = .no) ∧
    (review check_aaa2613985c0_30 e = .bothFailed ↔
      e.scope check_aaa2613985c0_30.context = .yes ∧ e.linked = .yes ∧
      e.performed check_aaa2613985c0_30.required = .no ∧ e.occurred check_aaa2613985c0_30.forbidden = .yes) :=
  outcomes check_aaa2613985c0_30 e
example : tests check_aaa2613985c0_30 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
