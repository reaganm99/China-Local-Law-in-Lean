import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第三十条（节选）　饲养宠物和信鸽应当符合相关规定，不得影响环境卫生以及他人安全和生活安宁。
对应履行行为与禁止行为
-/
def check_1afae8ff2aa6_30 : Rule :=
  ⟨"饲养宠物和信鸽", "符合相关规定", "影响环境卫生以及他人安全和生活安宁"⟩
theorem rule_1afae8ff2aa6_30 (e : Evidence) :
    (review check_1afae8ff2aa6_30 e = .bothMet ↔
      e.scope check_1afae8ff2aa6_30.context = .yes ∧ e.linked = .yes ∧
      e.performed check_1afae8ff2aa6_30.required = .yes ∧ e.occurred check_1afae8ff2aa6_30.forbidden = .no) ∧
    (review check_1afae8ff2aa6_30 e = .bothFailed ↔
      e.scope check_1afae8ff2aa6_30.context = .yes ∧ e.linked = .yes ∧
      e.performed check_1afae8ff2aa6_30.required = .no ∧ e.occurred check_1afae8ff2aa6_30.forbidden = .yes) :=
  outcomes check_1afae8ff2aa6_30 e
example : tests check_1afae8ff2aa6_30 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
