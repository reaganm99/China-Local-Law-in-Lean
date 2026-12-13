import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《衢州市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e
原文节选
第十四条（节选）　供水、供电、供气、供热、通信等公用企事业单位应当在经营场所的显著位置和官方网站公开服务范围、服务标准、资费标准等信息，建立停止服务的预警机制，不得违法拒绝或者中断服务。
对应履行行为与禁止行为
-/
def check_99ca78556179_14 : Rule :=
  ⟨"供水、供电、供气、供热、通信等公用企事业单位", "在经营场所的显著位置和官方网站公开服务范围、服务标准、资费标准等信息，建立停止服务的预警机制", "违法拒绝或者中断服务"⟩
theorem rule_99ca78556179_14 (e : Evidence) :
    (review check_99ca78556179_14 e = .bothMet ↔
      e.scope check_99ca78556179_14.context = .yes ∧ e.linked = .yes ∧
      e.performed check_99ca78556179_14.required = .yes ∧ e.occurred check_99ca78556179_14.forbidden = .no) ∧
    (review check_99ca78556179_14 e = .bothFailed ↔
      e.scope check_99ca78556179_14.context = .yes ∧ e.linked = .yes ∧
      e.performed check_99ca78556179_14.required = .no ∧ e.occurred check_99ca78556179_14.forbidden = .yes) :=
  outcomes check_99ca78556179_14 e
example : tests check_99ca78556179_14 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
