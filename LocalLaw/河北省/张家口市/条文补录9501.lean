import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文节选
第十四条（节选）　蔚县历史文化名城应当整体保护，保持传统格局、历史风貌和空间尺度，不得改变与其相互依存的自然景观和环境。
对应履行行为与禁止行为
-/
def check_87f7cfd59687_14 : Rule :=
  ⟨"蔚县历史文化名城", "整体保护，保持传统格局、历史风貌和空间尺度", "改变与其相互依存的自然景观和环境"⟩
theorem rule_87f7cfd59687_14 (e : Evidence) :
    (review check_87f7cfd59687_14 e = .bothMet ↔
      e.scope check_87f7cfd59687_14.context = .yes ∧ e.linked = .yes ∧
      e.performed check_87f7cfd59687_14.required = .yes ∧ e.occurred check_87f7cfd59687_14.forbidden = .no) ∧
    (review check_87f7cfd59687_14 e = .bothFailed ↔
      e.scope check_87f7cfd59687_14.context = .yes ∧ e.linked = .yes ∧
      e.performed check_87f7cfd59687_14.required = .no ∧ e.occurred check_87f7cfd59687_14.forbidden = .yes) :=
  outcomes check_87f7cfd59687_14 e
example : tests check_87f7cfd59687_14 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
