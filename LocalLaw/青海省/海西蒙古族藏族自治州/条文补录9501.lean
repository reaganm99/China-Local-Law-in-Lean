import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《海西蒙古族藏族自治州移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939b1ab17e3280
原文节选
第十一条（节选）　举办宗教活动倡导教职人员在移风易俗促进工作中发挥表率作用，树立节俭办教、理性信教、适度支出的宗教生活理念，捐赠应当自愿，不得强迫或摊派。
对应履行行为与禁止行为
-/
def check_23e49bfa13ee_11 : Rule :=
  ⟨"举办宗教活动倡导教职人员在移风易俗促进工作中发挥表率作用，树立节俭办教、理性信教、适度支出的宗教生活理念，捐赠", "自愿", "强迫或摊派"⟩
theorem rule_23e49bfa13ee_11 (e : Evidence) :
    (review check_23e49bfa13ee_11 e = .bothMet ↔
      e.scope check_23e49bfa13ee_11.context = .yes ∧ e.linked = .yes ∧
      e.performed check_23e49bfa13ee_11.required = .yes ∧ e.occurred check_23e49bfa13ee_11.forbidden = .no) ∧
    (review check_23e49bfa13ee_11 e = .bothFailed ↔
      e.scope check_23e49bfa13ee_11.context = .yes ∧ e.linked = .yes ∧
      e.performed check_23e49bfa13ee_11.required = .no ∧ e.occurred check_23e49bfa13ee_11.forbidden = .yes) :=
  outcomes check_23e49bfa13ee_11 e
example : tests check_23e49bfa13ee_11 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
