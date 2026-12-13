import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第四十二条（节选）　业主将住宅改变为经营性用房的，除遵守法律法规和管理规约外，应当经有利害关系业主一致同意，且不得影响物业管理区域内的公共空间使用、维护。
对应履行行为与禁止行为
-/
def check_964f80f2700f_42 : Rule :=
  ⟨"业主将住宅改变为经营性用房的，除遵守法律法规和管理规约外，", "经有利害关系业主一致同意", "影响物业管理区域内的公共空间使用、维护"⟩
theorem rule_964f80f2700f_42 (e : Evidence) :
    (review check_964f80f2700f_42 e = .bothMet ↔
      e.scope check_964f80f2700f_42.context = .yes ∧ e.linked = .yes ∧
      e.performed check_964f80f2700f_42.required = .yes ∧ e.occurred check_964f80f2700f_42.forbidden = .no) ∧
    (review check_964f80f2700f_42 e = .bothFailed ↔
      e.scope check_964f80f2700f_42.context = .yes ∧ e.linked = .yes ∧
      e.performed check_964f80f2700f_42.required = .no ∧ e.occurred check_964f80f2700f_42.forbidden = .yes) :=
  outcomes check_964f80f2700f_42 e
example : tests check_964f80f2700f_42 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
