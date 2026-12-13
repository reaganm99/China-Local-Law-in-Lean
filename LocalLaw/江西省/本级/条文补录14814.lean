import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第三十六条（节选）　交通运输综合执法机构依法对在公路上行驶的超限运输车辆进行检查时，被检查人员应当配合，接受检查，不得强行通过。
对应履行行为与禁止行为
-/
def check_ce5dd1c93fb7_36 : Rule :=
  ⟨"交通运输综合执法机构依法对在公路上行驶的超限运输车辆进行检查时，被检查人员", "配合，接受检查", "强行通过"⟩
theorem rule_ce5dd1c93fb7_36 (e : Evidence) :
    (review check_ce5dd1c93fb7_36 e = .bothMet ↔
      e.scope check_ce5dd1c93fb7_36.context = .yes ∧ e.linked = .yes ∧
      e.performed check_ce5dd1c93fb7_36.required = .yes ∧ e.occurred check_ce5dd1c93fb7_36.forbidden = .no) ∧
    (review check_ce5dd1c93fb7_36 e = .bothFailed ↔
      e.scope check_ce5dd1c93fb7_36.context = .yes ∧ e.linked = .yes ∧
      e.performed check_ce5dd1c93fb7_36.required = .no ∧ e.occurred check_ce5dd1c93fb7_36.forbidden = .yes) :=
  outcomes check_ce5dd1c93fb7_36 e
example : tests check_ce5dd1c93fb7_36 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
