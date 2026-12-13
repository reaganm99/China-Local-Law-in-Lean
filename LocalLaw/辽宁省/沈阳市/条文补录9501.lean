import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第三十二条（节选）　乘客应当持有效车票或者有效证件乘车，不得无票、持无效票、冒用他人乘车证件或者持伪造证件乘车。
对应履行行为与禁止行为
-/
def check_7cf88e5d32b3_32 : Rule :=
  ⟨"乘客", "持有效车票或者有效证件乘车", "无票、持无效票、冒用他人乘车证件或者持伪造证件乘车"⟩
theorem rule_7cf88e5d32b3_32 (e : Evidence) :
    (review check_7cf88e5d32b3_32 e = .bothMet ↔
      e.scope check_7cf88e5d32b3_32.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7cf88e5d32b3_32.required = .yes ∧ e.occurred check_7cf88e5d32b3_32.forbidden = .no) ∧
    (review check_7cf88e5d32b3_32 e = .bothFailed ↔
      e.scope check_7cf88e5d32b3_32.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7cf88e5d32b3_32.required = .no ∧ e.occurred check_7cf88e5d32b3_32.forbidden = .yes) :=
  outcomes check_7cf88e5d32b3_32 e
example : tests check_7cf88e5d32b3_32 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
