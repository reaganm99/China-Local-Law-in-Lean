import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文节选
第二十六条（节选）　生活垃圾应当做到日产日清，密闭运输，并清运到指定的垃圾消纳场所，不得乱堆乱倒。
对应履行行为与禁止行为
-/
def check_aa906319a45d_26 : Rule :=
  ⟨"生活垃圾", "做到日产日清，密闭运输，并清运到指定的垃圾消纳场所", "乱堆乱倒"⟩
theorem rule_aa906319a45d_26 (e : Evidence) :
    (review check_aa906319a45d_26 e = .bothMet ↔
      e.scope check_aa906319a45d_26.context = .yes ∧ e.linked = .yes ∧
      e.performed check_aa906319a45d_26.required = .yes ∧ e.occurred check_aa906319a45d_26.forbidden = .no) ∧
    (review check_aa906319a45d_26 e = .bothFailed ↔
      e.scope check_aa906319a45d_26.context = .yes ∧ e.linked = .yes ∧
      e.performed check_aa906319a45d_26.required = .no ∧ e.occurred check_aa906319a45d_26.forbidden = .yes) :=
  outcomes check_aa906319a45d_26 e
example : tests check_aa906319a45d_26 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
