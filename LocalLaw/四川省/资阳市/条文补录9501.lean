import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文节选
第三十六条（节选）　在城市道路上行驶的机动车辆应当保持外形完好、车身整洁，不得在行驶中影响环境卫生。
对应履行行为与禁止行为
-/
def check_c5a06f06bd49_36 : Rule :=
  ⟨"在城市道路上行驶的机动车辆", "保持外形完好、车身整洁", "在行驶中影响环境卫生"⟩
theorem rule_c5a06f06bd49_36 (e : Evidence) :
    (review check_c5a06f06bd49_36 e = .bothMet ↔
      e.scope check_c5a06f06bd49_36.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c5a06f06bd49_36.required = .yes ∧ e.occurred check_c5a06f06bd49_36.forbidden = .no) ∧
    (review check_c5a06f06bd49_36 e = .bothFailed ↔
      e.scope check_c5a06f06bd49_36.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c5a06f06bd49_36.required = .no ∧ e.occurred check_c5a06f06bd49_36.forbidden = .yes) :=
  outcomes check_c5a06f06bd49_36 e
example : tests check_c5a06f06bd49_36 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第十条（节选）　公用企事业单位应当进驻政务服务中心，不得强迫市场主体接受不合理的服务条件和费用。
对应履行行为与禁止行为
-/
def check_e2b28ad575cd_10 : Rule :=
  ⟨"公用企事业单位", "进驻政务服务中心", "强迫市场主体接受不合理的服务条件和费用"⟩
theorem rule_e2b28ad575cd_10 (e : Evidence) :
    (review check_e2b28ad575cd_10 e = .bothMet ↔
      e.scope check_e2b28ad575cd_10.context = .yes ∧ e.linked = .yes ∧
      e.performed check_e2b28ad575cd_10.required = .yes ∧ e.occurred check_e2b28ad575cd_10.forbidden = .no) ∧
    (review check_e2b28ad575cd_10 e = .bothFailed ↔
      e.scope check_e2b28ad575cd_10.context = .yes ∧ e.linked = .yes ∧
      e.performed check_e2b28ad575cd_10.required = .no ∧ e.occurred check_e2b28ad575cd_10.forbidden = .yes) :=
  outcomes check_e2b28ad575cd_10 e
example : tests check_e2b28ad575cd_10 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
