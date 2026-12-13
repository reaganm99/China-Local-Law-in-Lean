import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文节选
第三十七条（节选）　文物的利用应当坚持依法合规、合理适度，以确保文物安全为前提，不得破坏和损害文物、影响文物环境风貌。
对应履行行为与禁止行为
-/
def check_705e708effef_37 : Rule :=
  ⟨"文物的利用", "坚持依法合规、合理适度，以确保文物安全为前提", "破坏和损害文物、影响文物环境风貌"⟩
theorem rule_705e708effef_37 (e : Evidence) :
    (review check_705e708effef_37 e = .bothMet ↔
      e.scope check_705e708effef_37.context = .yes ∧ e.linked = .yes ∧
      e.performed check_705e708effef_37.required = .yes ∧ e.occurred check_705e708effef_37.forbidden = .no) ∧
    (review check_705e708effef_37 e = .bothFailed ↔
      e.scope check_705e708effef_37.context = .yes ∧ e.linked = .yes ∧
      e.performed check_705e708effef_37.required = .no ∧ e.occurred check_705e708effef_37.forbidden = .yes) :=
  outcomes check_705e708effef_37 e
example : tests check_705e708effef_37 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
