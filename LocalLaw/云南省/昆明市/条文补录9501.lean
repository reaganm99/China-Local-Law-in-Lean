import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第十二条（节选）　赡养人应当履行对老年人生活上照料的义务，不得违背老年人意愿将老年夫妻分开居住赡养。
对应履行行为与禁止行为
-/
def check_5e3c948f57b0_12 : Rule :=
  ⟨"赡养人", "履行对老年人生活上照料的义务", "违背老年人意愿将老年夫妻分开居住赡养"⟩
theorem rule_5e3c948f57b0_12 (e : Evidence) :
    (review check_5e3c948f57b0_12 e = .bothMet ↔
      e.scope check_5e3c948f57b0_12.context = .yes ∧ e.linked = .yes ∧
      e.performed check_5e3c948f57b0_12.required = .yes ∧ e.occurred check_5e3c948f57b0_12.forbidden = .no) ∧
    (review check_5e3c948f57b0_12 e = .bothFailed ↔
      e.scope check_5e3c948f57b0_12.context = .yes ∧ e.linked = .yes ∧
      e.performed check_5e3c948f57b0_12.required = .no ∧ e.occurred check_5e3c948f57b0_12.forbidden = .yes) :=
  outcomes check_5e3c948f57b0_12 e
example : tests check_5e3c948f57b0_12 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
