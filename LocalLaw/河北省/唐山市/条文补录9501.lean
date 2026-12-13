import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第十五条（节选）　志愿服务组织开展志愿服务活动时，应当依照法律、法规以及志愿服务组织章程的规定，不得从事非公益性活动。
对应履行行为与禁止行为
-/
def check_871dc37d252a_15 : Rule :=
  ⟨"志愿服务组织开展志愿服务活动时，", "依照法律、法规以及志愿服务组织章程的规定", "从事非公益性活动"⟩
theorem rule_871dc37d252a_15 (e : Evidence) :
    (review check_871dc37d252a_15 e = .bothMet ↔
      e.scope check_871dc37d252a_15.context = .yes ∧ e.linked = .yes ∧
      e.performed check_871dc37d252a_15.required = .yes ∧ e.occurred check_871dc37d252a_15.forbidden = .no) ∧
    (review check_871dc37d252a_15 e = .bothFailed ↔
      e.scope check_871dc37d252a_15.context = .yes ∧ e.linked = .yes ∧
      e.performed check_871dc37d252a_15.required = .no ∧ e.occurred check_871dc37d252a_15.forbidden = .yes) :=
  outcomes check_871dc37d252a_15 e
example : tests check_871dc37d252a_15 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
