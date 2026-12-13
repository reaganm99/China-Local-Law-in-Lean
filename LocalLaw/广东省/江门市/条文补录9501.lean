import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文节选
第十二条（节选）　历史文化街区应当整体保护，保持和延续其传统格局、传统文化、街巷肌理、历史风貌和空间尺度，不得改变与其相互依存的自然景观和环境。
对应履行行为与禁止行为
-/
def check_0e2108622560_12 : Rule :=
  ⟨"历史文化街区", "整体保护，保持和延续其传统格局、传统文化、街巷肌理、历史风貌和空间尺度", "改变与其相互依存的自然景观和环境"⟩
theorem rule_0e2108622560_12 (e : Evidence) :
    (review check_0e2108622560_12 e = .bothMet ↔
      e.scope check_0e2108622560_12.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0e2108622560_12.required = .yes ∧ e.occurred check_0e2108622560_12.forbidden = .no) ∧
    (review check_0e2108622560_12 e = .bothFailed ↔
      e.scope check_0e2108622560_12.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0e2108622560_12.required = .no ∧ e.occurred check_0e2108622560_12.forbidden = .yes) :=
  outcomes check_0e2108622560_12 e
example : tests check_0e2108622560_12 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
