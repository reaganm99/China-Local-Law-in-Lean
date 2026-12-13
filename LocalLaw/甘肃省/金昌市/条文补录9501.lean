import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文节选
第二十五条（节选）　自备水源的单位敷设管道必须在限定的范围内，不得擅自与公共供水管线连接。
对应履行行为与禁止行为
-/
def check_cf855e6c3864_25 : Rule :=
  ⟨"自备水源的单位敷设管道", "在限定的范围内", "擅自与公共供水管线连接"⟩
theorem rule_cf855e6c3864_25 (e : Evidence) :
    (review check_cf855e6c3864_25 e = .bothMet ↔
      e.scope check_cf855e6c3864_25.context = .yes ∧ e.linked = .yes ∧
      e.performed check_cf855e6c3864_25.required = .yes ∧ e.occurred check_cf855e6c3864_25.forbidden = .no) ∧
    (review check_cf855e6c3864_25 e = .bothFailed ↔
      e.scope check_cf855e6c3864_25.context = .yes ∧ e.linked = .yes ∧
      e.performed check_cf855e6c3864_25.required = .no ∧ e.occurred check_cf855e6c3864_25.forbidden = .yes) :=
  outcomes check_cf855e6c3864_25 e
example : tests check_cf855e6c3864_25 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
