import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文节选
第十五条（节选）　施划道路停车泊位应当充分考虑行人、车辆的通行需求，并不得影响其他公用设施的使用。
对应履行行为与禁止行为
-/
def check_b1f0c753829c_15 : Rule :=
  ⟨"施划道路停车泊位", "充分考虑行人、车辆的通行需求", "影响其他公用设施的使用"⟩
theorem rule_b1f0c753829c_15 (e : Evidence) :
    (review check_b1f0c753829c_15 e = .bothMet ↔
      e.scope check_b1f0c753829c_15.context = .yes ∧ e.linked = .yes ∧
      e.performed check_b1f0c753829c_15.required = .yes ∧ e.occurred check_b1f0c753829c_15.forbidden = .no) ∧
    (review check_b1f0c753829c_15 e = .bothFailed ↔
      e.scope check_b1f0c753829c_15.context = .yes ∧ e.linked = .yes ∧
      e.performed check_b1f0c753829c_15.required = .no ∧ e.occurred check_b1f0c753829c_15.forbidden = .yes) :=
  outcomes check_b1f0c753829c_15 e
example : tests check_b1f0c753829c_15 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第五十五条（节选）　车辆运输建筑垃圾应当覆盖密闭，不得洒漏。
对应履行行为与禁止行为
-/
def check_a351da003a05_55 : Rule :=
  ⟨"车辆运输建筑垃圾", "覆盖密闭", "洒漏"⟩
theorem rule_a351da003a05_55 (e : Evidence) :
    (review check_a351da003a05_55 e = .bothMet ↔
      e.scope check_a351da003a05_55.context = .yes ∧ e.linked = .yes ∧
      e.performed check_a351da003a05_55.required = .yes ∧ e.occurred check_a351da003a05_55.forbidden = .no) ∧
    (review check_a351da003a05_55 e = .bothFailed ↔
      e.scope check_a351da003a05_55.context = .yes ∧ e.linked = .yes ∧
      e.performed check_a351da003a05_55.required = .no ∧ e.occurred check_a351da003a05_55.forbidden = .yes) :=
  outcomes check_a351da003a05_55 e
example : tests check_a351da003a05_55 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
