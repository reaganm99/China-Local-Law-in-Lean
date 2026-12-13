import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《淮南市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
原文节选
第二十八条（节选）　非机动车停放者应当按照标识、标线，将非机动车有序停放在非机动车停放点，不得影响道路通行和市容环境秩序。
对应履行行为与禁止行为
-/
def check_6c355f97f29f_28 : Rule :=
  ⟨"非机动车停放者", "按照标识、标线，将非机动车有序停放在非机动车停放点", "影响道路通行和市容环境秩序"⟩
theorem rule_6c355f97f29f_28 (e : Evidence) :
    (review check_6c355f97f29f_28 e = .bothMet ↔
      e.scope check_6c355f97f29f_28.context = .yes ∧ e.linked = .yes ∧
      e.performed check_6c355f97f29f_28.required = .yes ∧ e.occurred check_6c355f97f29f_28.forbidden = .no) ∧
    (review check_6c355f97f29f_28 e = .bothFailed ↔
      e.scope check_6c355f97f29f_28.context = .yes ∧ e.linked = .yes ∧
      e.performed check_6c355f97f29f_28.required = .no ∧ e.occurred check_6c355f97f29f_28.forbidden = .yes) :=
  outcomes check_6c355f97f29f_28 e
example : tests check_6c355f97f29f_28 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
