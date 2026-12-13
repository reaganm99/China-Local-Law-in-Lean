import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《三亚市乡村民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f
原文节选
第十七条（节选）　市、区有关主管部门应当简化乡村民宿开办流程，提高办事效率，除国家和本省有关规定外，不得增设开办乡村民宿限制性条件。
对应履行行为与禁止行为
-/
def check_c97512fdbe0e_17 : Rule :=
  ⟨"市、区有关主管部门", "简化乡村民宿开办流程，提高办事效率，除国家和本省有关规定外", "增设开办乡村民宿限制性条件"⟩
theorem rule_c97512fdbe0e_17 (e : Evidence) :
    (review check_c97512fdbe0e_17 e = .bothMet ↔
      e.scope check_c97512fdbe0e_17.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c97512fdbe0e_17.required = .yes ∧ e.occurred check_c97512fdbe0e_17.forbidden = .no) ∧
    (review check_c97512fdbe0e_17 e = .bothFailed ↔
      e.scope check_c97512fdbe0e_17.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c97512fdbe0e_17.required = .no ∧ e.occurred check_c97512fdbe0e_17.forbidden = .yes) :=
  outcomes check_c97512fdbe0e_17 e
example : tests check_c97512fdbe0e_17 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
