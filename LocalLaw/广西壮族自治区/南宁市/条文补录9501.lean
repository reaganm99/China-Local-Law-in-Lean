import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第十六条（节选）　公园内设置水、电、燃气、通信等管线，应当埋地敷设，不得影响公园景观。
对应履行行为与禁止行为
-/
def check_53f630ee850d_16 : Rule :=
  ⟨"公园内设置水、电、燃气、通信等管线，", "埋地敷设", "影响公园景观"⟩
theorem rule_53f630ee850d_16 (e : Evidence) :
    (review check_53f630ee850d_16 e = .bothMet ↔
      e.scope check_53f630ee850d_16.context = .yes ∧ e.linked = .yes ∧
      e.performed check_53f630ee850d_16.required = .yes ∧ e.occurred check_53f630ee850d_16.forbidden = .no) ∧
    (review check_53f630ee850d_16 e = .bothFailed ↔
      e.scope check_53f630ee850d_16.context = .yes ∧ e.linked = .yes ∧
      e.performed check_53f630ee850d_16.required = .no ∧ e.occurred check_53f630ee850d_16.forbidden = .yes) :=
  outcomes check_53f630ee850d_16 e
example : tests check_53f630ee850d_16 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文节选
第四十七条（节选）　按本条例规定收取的市政设施占用费、挖掘修复费和其它费用，应当按有关规定存入财政专户，专用于市政设施的养护和维修，不得挪作他用。
对应履行行为与禁止行为
-/
def check_8307063fe04e_47 : Rule :=
  ⟨"按本条例规定收取的市政设施占用费、挖掘修复费和其它费用，", "按有关规定存入财政专户，专用于市政设施的养护和维修", "挪作他用"⟩
theorem rule_8307063fe04e_47 (e : Evidence) :
    (review check_8307063fe04e_47 e = .bothMet ↔
      e.scope check_8307063fe04e_47.context = .yes ∧ e.linked = .yes ∧
      e.performed check_8307063fe04e_47.required = .yes ∧ e.occurred check_8307063fe04e_47.forbidden = .no) ∧
    (review check_8307063fe04e_47 e = .bothFailed ↔
      e.scope check_8307063fe04e_47.context = .yes ∧ e.linked = .yes ∧
      e.performed check_8307063fe04e_47.required = .no ∧ e.occurred check_8307063fe04e_47.forbidden = .yes) :=
  outcomes check_8307063fe04e_47 e
example : tests check_8307063fe04e_47 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《南宁市昆仑关保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baef2ca353c9b
原文节选
第十九条（节选）　从事经营、服务的单位和个人应当在服务网点开展活动，服从昆仑关管理机构管理，不得乱搭乱建设施、乱摆放物品。
对应履行行为与禁止行为
-/
def check_7ffb79c0b015_19 : Rule :=
  ⟨"从事经营、服务的单位和个人", "在服务网点开展活动，服从昆仑关管理机构管理", "乱搭乱建设施、乱摆放物品"⟩
theorem rule_7ffb79c0b015_19 (e : Evidence) :
    (review check_7ffb79c0b015_19 e = .bothMet ↔
      e.scope check_7ffb79c0b015_19.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7ffb79c0b015_19.required = .yes ∧ e.occurred check_7ffb79c0b015_19.forbidden = .no) ∧
    (review check_7ffb79c0b015_19 e = .bothFailed ↔
      e.scope check_7ffb79c0b015_19.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7ffb79c0b015_19.required = .no ∧ e.occurred check_7ffb79c0b015_19.forbidden = .yes) :=
  outcomes check_7ffb79c0b015_19 e
example : tests check_7ffb79c0b015_19 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
