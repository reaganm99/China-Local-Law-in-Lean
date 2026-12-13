import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第二十三条（节选）　运输煤炭、砂土、石灰等易产生扬尘物料的车辆应当密闭或者严密加盖篷布，未密闭或者未严密加盖篷布、超载等不符合装载要求的车辆，不得驶出厂区。
对应履行行为与禁止行为
-/
def check_b092dfed780c_23 : Rule :=
  ⟨"运输煤炭、砂土、石灰等易产生扬尘物料的车辆", "密闭或者严密加盖篷布，未密闭或者未严密加盖篷布、超载等不符合装载要求的车辆", "驶出厂区"⟩
theorem rule_b092dfed780c_23 (e : Evidence) :
    (review check_b092dfed780c_23 e = .bothMet ↔
      e.scope check_b092dfed780c_23.context = .yes ∧ e.linked = .yes ∧
      e.performed check_b092dfed780c_23.required = .yes ∧ e.occurred check_b092dfed780c_23.forbidden = .no) ∧
    (review check_b092dfed780c_23 e = .bothFailed ↔
      e.scope check_b092dfed780c_23.context = .yes ∧ e.linked = .yes ∧
      e.performed check_b092dfed780c_23.required = .no ∧ e.occurred check_b092dfed780c_23.forbidden = .yes) :=
  outcomes check_b092dfed780c_23 e
example : tests check_b092dfed780c_23 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
