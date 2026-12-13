import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《延安市宝塔山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac790ef4cb0
原文节选
第二十一条（节选）　在宝塔山生态风貌治理过程中，应当保留并修复保护区、环境风貌控制区内有价值的人文景观，让原有记忆贯穿于整个设计中，不得对修复治理区域周边的生态环境和历史风貌造成破坏。
对应履行行为与禁止行为
-/
def check_f598022aefb8_21 : Rule :=
  ⟨"在宝塔山生态风貌治理过程中，", "保留并修复保护区、环境风貌控制区内有价值的人文景观，让原有记忆贯穿于整个设计中", "对修复治理区域周边的生态环境和历史风貌造成破坏"⟩
theorem rule_f598022aefb8_21 (e : Evidence) :
    (review check_f598022aefb8_21 e = .bothMet ↔
      e.scope check_f598022aefb8_21.context = .yes ∧ e.linked = .yes ∧
      e.performed check_f598022aefb8_21.required = .yes ∧ e.occurred check_f598022aefb8_21.forbidden = .no) ∧
    (review check_f598022aefb8_21 e = .bothFailed ↔
      e.scope check_f598022aefb8_21.context = .yes ∧ e.linked = .yes ∧
      e.performed check_f598022aefb8_21.required = .no ∧ e.occurred check_f598022aefb8_21.forbidden = .yes) :=
  outcomes check_f598022aefb8_21 e
example : tests check_f598022aefb8_21 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
