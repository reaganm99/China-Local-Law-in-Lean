import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第三十条（节选）　住房公积金的增值收益应当存入管理中心在受委托银行开立的住房公积金增值收益专户，用于建立住房公积金贷款风险准备金、管理中心的管理费用和建设城市廉租住房的补充资金，不得挪作他用。
对应履行行为与禁止行为
-/
def check_3bb4f3e4859a_30 : Rule :=
  ⟨"住房公积金的增值收益", "存入管理中心在受委托银行开立的住房公积金增值收益专户，用于建立住房公积金贷款风险准备金、管理中心的管理费用和建设城市廉租住房的补充资金", "挪作他用"⟩
theorem rule_3bb4f3e4859a_30 (e : Evidence) :
    (review check_3bb4f3e4859a_30 e = .bothMet ↔
      e.scope check_3bb4f3e4859a_30.context = .yes ∧ e.linked = .yes ∧
      e.performed check_3bb4f3e4859a_30.required = .yes ∧ e.occurred check_3bb4f3e4859a_30.forbidden = .no) ∧
    (review check_3bb4f3e4859a_30 e = .bothFailed ↔
      e.scope check_3bb4f3e4859a_30.context = .yes ∧ e.linked = .yes ∧
      e.performed check_3bb4f3e4859a_30.required = .no ∧ e.occurred check_3bb4f3e4859a_30.forbidden = .yes) :=
  outcomes check_3bb4f3e4859a_30 e
example : tests check_3bb4f3e4859a_30 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第五十七条（节选）　对中止运行的车辆应当妥善保管，不得使用。
对应履行行为与禁止行为
-/
def check_ea838167428b_57 : Rule :=
  ⟨"对中止运行的车辆", "妥善保管", "使用"⟩
theorem rule_ea838167428b_57 (e : Evidence) :
    (review check_ea838167428b_57 e = .bothMet ↔
      e.scope check_ea838167428b_57.context = .yes ∧ e.linked = .yes ∧
      e.performed check_ea838167428b_57.required = .yes ∧ e.occurred check_ea838167428b_57.forbidden = .no) ∧
    (review check_ea838167428b_57 e = .bothFailed ↔
      e.scope check_ea838167428b_57.context = .yes ∧ e.linked = .yes ∧
      e.performed check_ea838167428b_57.required = .no ∧ e.occurred check_ea838167428b_57.forbidden = .yes) :=
  outcomes check_ea838167428b_57 e
example : tests check_ea838167428b_57 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
