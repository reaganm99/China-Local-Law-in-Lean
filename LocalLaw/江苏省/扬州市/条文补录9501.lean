import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第十七条（节选）　风景名胜区内的自然资源、人文景观和生态环境应当根据可持续发展的原则，严格实施整体保护，不得破坏或者随意改变。
对应履行行为与禁止行为
-/
def check_d20a6d265fb1_17 : Rule :=
  ⟨"风景名胜区内的自然资源、人文景观和生态环境", "根据可持续发展的原则，严格实施整体保护", "破坏或者随意改变"⟩
theorem rule_d20a6d265fb1_17 (e : Evidence) :
    (review check_d20a6d265fb1_17 e = .bothMet ↔
      e.scope check_d20a6d265fb1_17.context = .yes ∧ e.linked = .yes ∧
      e.performed check_d20a6d265fb1_17.required = .yes ∧ e.occurred check_d20a6d265fb1_17.forbidden = .no) ∧
    (review check_d20a6d265fb1_17 e = .bothFailed ↔
      e.scope check_d20a6d265fb1_17.context = .yes ∧ e.linked = .yes ∧
      e.performed check_d20a6d265fb1_17.required = .no ∧ e.occurred check_d20a6d265fb1_17.forbidden = .yes) :=
  outcomes check_d20a6d265fb1_17 e
example : tests check_d20a6d265fb1_17 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
