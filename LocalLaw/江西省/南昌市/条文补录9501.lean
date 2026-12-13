import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第二十七条（节选）　农贸市场开办者应当按照农贸市场建设规范在农贸市场内划定食用农产品自产自销专用摊位，供临时销售自产食用农产品的销售者使用，不得向自产食用农产品的销售者收取摊位使用费。
对应履行行为与禁止行为
-/
def check_738bdd90df0a_27 : Rule :=
  ⟨"农贸市场开办者", "按照农贸市场建设规范在农贸市场内划定食用农产品自产自销专用摊位，供临时销售自产食用农产品的销售者使用", "向自产食用农产品的销售者收取摊位使用费"⟩
theorem rule_738bdd90df0a_27 (e : Evidence) :
    (review check_738bdd90df0a_27 e = .bothMet ↔
      e.scope check_738bdd90df0a_27.context = .yes ∧ e.linked = .yes ∧
      e.performed check_738bdd90df0a_27.required = .yes ∧ e.occurred check_738bdd90df0a_27.forbidden = .no) ∧
    (review check_738bdd90df0a_27 e = .bothFailed ↔
      e.scope check_738bdd90df0a_27.context = .yes ∧ e.linked = .yes ∧
      e.performed check_738bdd90df0a_27.required = .no ∧ e.occurred check_738bdd90df0a_27.forbidden = .yes) :=
  outcomes check_738bdd90df0a_27 e
example : tests check_738bdd90df0a_27 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
