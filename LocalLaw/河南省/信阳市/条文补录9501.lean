import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第三十条（节选）　经营者应当在市容环境卫生行政主管部门规定的时段内文明经营，保持场地整洁，及时清理，不得遗留杂物。
对应履行行为与禁止行为
-/
def check_e96b4b3ef705_30 : Rule :=
  ⟨"经营者", "在市容环境卫生行政主管部门规定的时段内文明经营，保持场地整洁，及时清理", "遗留杂物"⟩
theorem rule_e96b4b3ef705_30 (e : Evidence) :
    (review check_e96b4b3ef705_30 e = .bothMet ↔
      e.scope check_e96b4b3ef705_30.context = .yes ∧ e.linked = .yes ∧
      e.performed check_e96b4b3ef705_30.required = .yes ∧ e.occurred check_e96b4b3ef705_30.forbidden = .no) ∧
    (review check_e96b4b3ef705_30 e = .bothFailed ↔
      e.scope check_e96b4b3ef705_30.context = .yes ∧ e.linked = .yes ∧
      e.performed check_e96b4b3ef705_30.required = .no ∧ e.occurred check_e96b4b3ef705_30.forbidden = .yes) :=
  outcomes check_e96b4b3ef705_30 e
example : tests check_e96b4b3ef705_30 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
