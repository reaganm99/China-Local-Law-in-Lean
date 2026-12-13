import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第十九条（节选）　行政审批中介服务事项应当有法律、法规或者国务院决定依据，已取消的行政审批事项，不得转为中介服务。
对应履行行为与禁止行为
-/
def check_3d593e3ad18e_19 : Rule :=
  ⟨"行政审批中介服务事项", "有法律、法规或者国务院决定依据，已取消的行政审批事项", "转为中介服务"⟩
theorem rule_3d593e3ad18e_19 (e : Evidence) :
    (review check_3d593e3ad18e_19 e = .bothMet ↔
      e.scope check_3d593e3ad18e_19.context = .yes ∧ e.linked = .yes ∧
      e.performed check_3d593e3ad18e_19.required = .yes ∧ e.occurred check_3d593e3ad18e_19.forbidden = .no) ∧
    (review check_3d593e3ad18e_19 e = .bothFailed ↔
      e.scope check_3d593e3ad18e_19.context = .yes ∧ e.linked = .yes ∧
      e.performed check_3d593e3ad18e_19.required = .no ∧ e.occurred check_3d593e3ad18e_19.forbidden = .yes) :=
  outcomes check_3d593e3ad18e_19 e
example : tests check_3d593e3ad18e_19 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第二十条（节选）　供水、供电、供气和通信等公用企事业单位应当进驻政务服务中心，公开服务范围、标准、收费、流程、办理时限等信息，简化报装程序、压缩报装时间、降低报装成本，不得强迫市场主体接受不合理的服务条件和费用。
对应履行行为与禁止行为
-/
def check_3d593e3ad18e_20 : Rule :=
  ⟨"供水、供电、供气和通信等公用企事业单位", "进驻政务服务中心，公开服务范围、标准、收费、流程、办理时限等信息，简化报装程序、压缩报装时间、降低报装成本", "强迫市场主体接受不合理的服务条件和费用"⟩
theorem rule_3d593e3ad18e_20 (e : Evidence) :
    (review check_3d593e3ad18e_20 e = .bothMet ↔
      e.scope check_3d593e3ad18e_20.context = .yes ∧ e.linked = .yes ∧
      e.performed check_3d593e3ad18e_20.required = .yes ∧ e.occurred check_3d593e3ad18e_20.forbidden = .no) ∧
    (review check_3d593e3ad18e_20 e = .bothFailed ↔
      e.scope check_3d593e3ad18e_20.context = .yes ∧ e.linked = .yes ∧
      e.performed check_3d593e3ad18e_20.required = .no ∧ e.occurred check_3d593e3ad18e_20.forbidden = .yes) :=
  outcomes check_3d593e3ad18e_20 e
example : tests check_3d593e3ad18e_20 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
