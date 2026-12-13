import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第二十三条（节选）　供水、供电、供气和通信等公用企事业单位应当向社会公开服务范围、标准、收费、流程、办理时限等信息，不得强迫市场主体接受不合理的服务条件和费用。
对应履行行为与禁止行为
-/
def check_8dd29563165c_23 : Rule :=
  ⟨"供水、供电、供气和通信等公用企事业单位", "向社会公开服务范围、标准、收费、流程、办理时限等信息", "强迫市场主体接受不合理的服务条件和费用"⟩
theorem rule_8dd29563165c_23 (e : Evidence) :
    (review check_8dd29563165c_23 e = .bothMet ↔
      e.scope check_8dd29563165c_23.context = .yes ∧ e.linked = .yes ∧
      e.performed check_8dd29563165c_23.required = .yes ∧ e.occurred check_8dd29563165c_23.forbidden = .no) ∧
    (review check_8dd29563165c_23 e = .bothFailed ↔
      e.scope check_8dd29563165c_23.context = .yes ∧ e.linked = .yes ∧
      e.performed check_8dd29563165c_23.required = .no ∧ e.occurred check_8dd29563165c_23.forbidden = .yes) :=
  outcomes check_8dd29563165c_23 e
example : tests check_8dd29563165c_23 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
