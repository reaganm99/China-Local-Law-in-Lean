import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文节选
第二十九条（节选）　游客应当文明游园，爱护公物，保护环境，遵守游园须知及公园有关管理规定，听从工作人员的引导和管理，不得妨碍他人游览和休憩。
对应履行行为与禁止行为
-/
def check_2c8faa8e105d_29 : Rule :=
  ⟨"游客", "文明游园，爱护公物，保护环境，遵守游园须知及公园有关管理规定，听从工作人员的引导和管理", "妨碍他人游览和休憩"⟩
theorem rule_2c8faa8e105d_29 (e : Evidence) :
    (review check_2c8faa8e105d_29 e = .bothMet ↔
      e.scope check_2c8faa8e105d_29.context = .yes ∧ e.linked = .yes ∧
      e.performed check_2c8faa8e105d_29.required = .yes ∧ e.occurred check_2c8faa8e105d_29.forbidden = .no) ∧
    (review check_2c8faa8e105d_29 e = .bothFailed ↔
      e.scope check_2c8faa8e105d_29.context = .yes ∧ e.linked = .yes ∧
      e.performed check_2c8faa8e105d_29.required = .no ∧ e.occurred check_2c8faa8e105d_29.forbidden = .yes) :=
  outcomes check_2c8faa8e105d_29 e
example : tests check_2c8faa8e105d_29 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
