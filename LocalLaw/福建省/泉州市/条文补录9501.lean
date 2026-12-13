import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第二十二条（节选）　设列严重失信主体名单的领域，应当以法律、法规或者党中央、国务院政策文件规定为依据，不得擅自增加或者扩展。
对应履行行为与禁止行为
-/
def check_c3f7e276aea0_22 : Rule :=
  ⟨"设列严重失信主体名单的领域，", "以法律、法规或者党中央、国务院政策文件规定为依据", "擅自增加或者扩展"⟩
theorem rule_c3f7e276aea0_22 (e : Evidence) :
    (review check_c3f7e276aea0_22 e = .bothMet ↔
      e.scope check_c3f7e276aea0_22.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c3f7e276aea0_22.required = .yes ∧ e.occurred check_c3f7e276aea0_22.forbidden = .no) ∧
    (review check_c3f7e276aea0_22 e = .bothFailed ↔
      e.scope check_c3f7e276aea0_22.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c3f7e276aea0_22.required = .no ∧ e.occurred check_c3f7e276aea0_22.forbidden = .yes) :=
  outcomes check_c3f7e276aea0_22 e
example : tests check_c3f7e276aea0_22 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
