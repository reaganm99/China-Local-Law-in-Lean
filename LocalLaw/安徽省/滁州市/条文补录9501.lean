import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《滁州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2
原文节选
第二十四条（节选）　对非物质文化遗产的利用，应当以尊重其原真性、文化内涵及自然演变进程为原则，保持其原有的文化生态和文化风貌，不得歪曲、贬损、滥用。
对应履行行为与禁止行为
-/
def check_a13211c19c37_24 : Rule :=
  ⟨"对非物质文化遗产的利用，", "以尊重其原真性、文化内涵及自然演变进程为原则，保持其原有的文化生态和文化风貌", "歪曲、贬损、滥用"⟩
theorem rule_a13211c19c37_24 (e : Evidence) :
    (review check_a13211c19c37_24 e = .bothMet ↔
      e.scope check_a13211c19c37_24.context = .yes ∧ e.linked = .yes ∧
      e.performed check_a13211c19c37_24.required = .yes ∧ e.occurred check_a13211c19c37_24.forbidden = .no) ∧
    (review check_a13211c19c37_24 e = .bothFailed ↔
      e.scope check_a13211c19c37_24.context = .yes ∧ e.linked = .yes ∧
      e.performed check_a13211c19c37_24.required = .no ∧ e.occurred check_a13211c19c37_24.forbidden = .yes) :=
  outcomes check_a13211c19c37_24 e
example : tests check_a13211c19c37_24 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
