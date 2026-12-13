import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文节选
第九条（节选）　换热站应当在供热区域内独立设置，除特殊情况外，不得设在地下室、地下车库等地下空间。
对应履行行为与禁止行为
-/
def check_5d7cb166ef77_9 : Rule :=
  ⟨"换热站", "在供热区域内独立设置，除特殊情况外", "设在地下室、地下车库等地下空间"⟩
theorem rule_5d7cb166ef77_9 (e : Evidence) :
    (review check_5d7cb166ef77_9 e = .bothMet ↔
      e.scope check_5d7cb166ef77_9.context = .yes ∧ e.linked = .yes ∧
      e.performed check_5d7cb166ef77_9.required = .yes ∧ e.occurred check_5d7cb166ef77_9.forbidden = .no) ∧
    (review check_5d7cb166ef77_9 e = .bothFailed ↔
      e.scope check_5d7cb166ef77_9.context = .yes ∧ e.linked = .yes ∧
      e.performed check_5d7cb166ef77_9.required = .no ∧ e.occurred check_5d7cb166ef77_9.forbidden = .yes) :=
  outcomes check_5d7cb166ef77_9 e
example : tests check_5d7cb166ef77_9 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
