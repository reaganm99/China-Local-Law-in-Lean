import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《鞍山市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2
原文节选
第五条（节选）　从事技术交易活动，应当遵守法律、法规，遵循自愿、平等、互利有偿和诚实信用的原则，维护经济秩序和社会公共利益，不得侵害自然人、法人和其他组织的合法权益。
对应履行行为与禁止行为
-/
def check_2b88db53c693_5 : Rule :=
  ⟨"从事技术交易活动，", "遵守法律、法规，遵循自愿、平等、互利有偿和诚实信用的原则，维护经济秩序和社会公共利益", "侵害自然人、法人和其他组织的合法权益"⟩
theorem rule_2b88db53c693_5 (e : Evidence) :
    (review check_2b88db53c693_5 e = .bothMet ↔
      e.scope check_2b88db53c693_5.context = .yes ∧ e.linked = .yes ∧
      e.performed check_2b88db53c693_5.required = .yes ∧ e.occurred check_2b88db53c693_5.forbidden = .no) ∧
    (review check_2b88db53c693_5 e = .bothFailed ↔
      e.scope check_2b88db53c693_5.context = .yes ∧ e.linked = .yes ∧
      e.performed check_2b88db53c693_5.required = .no ∧ e.occurred check_2b88db53c693_5.forbidden = .yes) :=
  outcomes check_2b88db53c693_5 e
example : tests check_2b88db53c693_5 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
