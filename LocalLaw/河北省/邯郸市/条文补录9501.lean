import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第五十八条（节选）　产生餐厨垃圾的单位，应当自行或者委托环境卫生专业管理部门收集、清运和集中处理，并在县级以上人民政府指定的地点消纳，不得出售、倒运或者擅自处理。
对应履行行为与禁止行为
-/
def check_2b7615f24642_58 : Rule :=
  ⟨"产生餐厨垃圾的单位，", "自行或者委托环境卫生专业管理部门收集、清运和集中处理，并在县级以上人民政府指定的地点消纳", "出售、倒运或者擅自处理"⟩
theorem rule_2b7615f24642_58 (e : Evidence) :
    (review check_2b7615f24642_58 e = .bothMet ↔
      e.scope check_2b7615f24642_58.context = .yes ∧ e.linked = .yes ∧
      e.performed check_2b7615f24642_58.required = .yes ∧ e.occurred check_2b7615f24642_58.forbidden = .no) ∧
    (review check_2b7615f24642_58 e = .bothFailed ↔
      e.scope check_2b7615f24642_58.context = .yes ∧ e.linked = .yes ∧
      e.performed check_2b7615f24642_58.required = .no ∧ e.occurred check_2b7615f24642_58.forbidden = .yes) :=
  outcomes check_2b7615f24642_58 e
example : tests check_2b7615f24642_58 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
