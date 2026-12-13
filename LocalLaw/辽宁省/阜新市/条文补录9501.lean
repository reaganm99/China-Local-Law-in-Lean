import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《阜新市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984819d913c0
原文节选
第二十一条（节选）　县人民政府林业和草原行政主管部门应当严格执行林木采伐限额管理制度，除抚育更新性质的采伐外，不得批准对防风固沙林网、林带进行采伐。
对应履行行为与禁止行为
-/
def check_b8d03d69c54a_21 : Rule :=
  ⟨"县人民政府林业和草原行政主管部门", "严格执行林木采伐限额管理制度，除抚育更新性质的采伐外", "批准对防风固沙林网、林带进行采伐"⟩
theorem rule_b8d03d69c54a_21 (e : Evidence) :
    (review check_b8d03d69c54a_21 e = .bothMet ↔
      e.scope check_b8d03d69c54a_21.context = .yes ∧ e.linked = .yes ∧
      e.performed check_b8d03d69c54a_21.required = .yes ∧ e.occurred check_b8d03d69c54a_21.forbidden = .no) ∧
    (review check_b8d03d69c54a_21 e = .bothFailed ↔
      e.scope check_b8d03d69c54a_21.context = .yes ∧ e.linked = .yes ∧
      e.performed check_b8d03d69c54a_21.required = .no ∧ e.occurred check_b8d03d69c54a_21.forbidden = .yes) :=
  outcomes check_b8d03d69c54a_21 e
example : tests check_b8d03d69c54a_21 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
