import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第十九条（节选）　所有人、管理人或者使用人应当严格按照白酒传统酿造技艺规范，持续、合理使用进入名录的老窖池、老作坊和储酒空间，不得损害老窖池、老作坊和储酒空间酿酒和陈酿功能。
对应履行行为与禁止行为
-/
def check_98c468a8704c_19 : Rule :=
  ⟨"所有人、管理人或者使用人", "严格按照白酒传统酿造技艺规范，持续、合理使用进入名录的老窖池、老作坊和储酒空间", "损害老窖池、老作坊和储酒空间酿酒和陈酿功能"⟩
theorem rule_98c468a8704c_19 (e : Evidence) :
    (review check_98c468a8704c_19 e = .bothMet ↔
      e.scope check_98c468a8704c_19.context = .yes ∧ e.linked = .yes ∧
      e.performed check_98c468a8704c_19.required = .yes ∧ e.occurred check_98c468a8704c_19.forbidden = .no) ∧
    (review check_98c468a8704c_19 e = .bothFailed ↔
      e.scope check_98c468a8704c_19.context = .yes ∧ e.linked = .yes ∧
      e.performed check_98c468a8704c_19.required = .no ∧ e.occurred check_98c468a8704c_19.forbidden = .yes) :=
  outcomes check_98c468a8704c_19 e
example : tests check_98c468a8704c_19 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
