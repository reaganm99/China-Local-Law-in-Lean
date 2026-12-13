import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文节选
第十八条（节选）　财政给予农民专业合作社的直接补助和他人捐赠所形成的财产，应当用于农民专业合作社的建设和发展，并按成员人数平均量化到每个成员账户，参与分配，不得转让。
对应履行行为与禁止行为
-/
def check_e843eefbe43f_18 : Rule :=
  ⟨"财政给予农民专业合作社的直接补助和他人捐赠所形成的财产，", "用于农民专业合作社的建设和发展，并按成员人数平均量化到每个成员账户，参与分配", "转让"⟩
theorem rule_e843eefbe43f_18 (e : Evidence) :
    (review check_e843eefbe43f_18 e = .bothMet ↔
      e.scope check_e843eefbe43f_18.context = .yes ∧ e.linked = .yes ∧
      e.performed check_e843eefbe43f_18.required = .yes ∧ e.occurred check_e843eefbe43f_18.forbidden = .no) ∧
    (review check_e843eefbe43f_18 e = .bothFailed ↔
      e.scope check_e843eefbe43f_18.context = .yes ∧ e.linked = .yes ∧
      e.performed check_e843eefbe43f_18.required = .no ∧ e.occurred check_e843eefbe43f_18.forbidden = .yes) :=
  outcomes check_e843eefbe43f_18 e
example : tests check_e843eefbe43f_18 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
