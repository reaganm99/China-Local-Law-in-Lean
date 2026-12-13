import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《阜阳市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d67ee7501b3
原文节选
第十三条（节选）　电梯使用单位发生变更的，自电梯移交十五日内，原使用单位应当依法办理注销手续，并向新使用单位移交完整的电梯安全技术档案，不得毁损或者以任何理由拒绝移交。
对应履行行为与禁止行为
-/
def check_c3bd49e4f748_13 : Rule :=
  ⟨"电梯使用单位发生变更的，自电梯移交十五日内，原使用单位", "依法办理注销手续，并向新使用单位移交完整的电梯安全技术档案", "毁损或者以任何理由拒绝移交"⟩
theorem rule_c3bd49e4f748_13 (e : Evidence) :
    (review check_c3bd49e4f748_13 e = .bothMet ↔
      e.scope check_c3bd49e4f748_13.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c3bd49e4f748_13.required = .yes ∧ e.occurred check_c3bd49e4f748_13.forbidden = .no) ∧
    (review check_c3bd49e4f748_13 e = .bothFailed ↔
      e.scope check_c3bd49e4f748_13.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c3bd49e4f748_13.required = .no ∧ e.occurred check_c3bd49e4f748_13.forbidden = .yes) :=
  outcomes check_c3bd49e4f748_13 e
example : tests check_c3bd49e4f748_13 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
