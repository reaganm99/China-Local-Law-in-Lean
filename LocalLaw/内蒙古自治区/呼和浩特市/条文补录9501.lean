import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市基本菜田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c
原文节选
第十八条（节选）　新菜地开发建设基金应当上缴同级财政，作为扶持基本菜田建设预算资金来源，专项用于基本菜田开发建设、改造，不得挪作他用。
对应履行行为与禁止行为
-/
def check_e87c20c9ba9e_18 : Rule :=
  ⟨"新菜地开发建设基金", "上缴同级财政，作为扶持基本菜田建设预算资金来源，专项用于基本菜田开发建设、改造", "挪作他用"⟩
theorem rule_e87c20c9ba9e_18 (e : Evidence) :
    (review check_e87c20c9ba9e_18 e = .bothMet ↔
      e.scope check_e87c20c9ba9e_18.context = .yes ∧ e.linked = .yes ∧
      e.performed check_e87c20c9ba9e_18.required = .yes ∧ e.occurred check_e87c20c9ba9e_18.forbidden = .no) ∧
    (review check_e87c20c9ba9e_18 e = .bothFailed ↔
      e.scope check_e87c20c9ba9e_18.context = .yes ∧ e.linked = .yes ∧
      e.performed check_e87c20c9ba9e_18.required = .no ∧ e.occurred check_e87c20c9ba9e_18.forbidden = .yes) :=
  outcomes check_e87c20c9ba9e_18 e
example : tests check_e87c20c9ba9e_18 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
