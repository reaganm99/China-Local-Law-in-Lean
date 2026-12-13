import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文节选
第二十六条（节选）　生活垃圾处理费应当专项用于生活垃圾的收集、运输和处置，不得挪作他用。
对应履行行为与禁止行为
-/
def check_cbaa54626751_26 : Rule :=
  ⟨"生活垃圾处理费", "专项用于生活垃圾的收集、运输和处置", "挪作他用"⟩
theorem rule_cbaa54626751_26 (e : Evidence) :
    (review check_cbaa54626751_26 e = .bothMet ↔
      e.scope check_cbaa54626751_26.context = .yes ∧ e.linked = .yes ∧
      e.performed check_cbaa54626751_26.required = .yes ∧ e.occurred check_cbaa54626751_26.forbidden = .no) ∧
    (review check_cbaa54626751_26 e = .bothFailed ↔
      e.scope check_cbaa54626751_26.context = .yes ∧ e.linked = .yes ∧
      e.performed check_cbaa54626751_26.required = .no ∧ e.occurred check_cbaa54626751_26.forbidden = .yes) :=
  outcomes check_cbaa54626751_26 e
example : tests check_cbaa54626751_26 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
