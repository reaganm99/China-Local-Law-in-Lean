import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文节选
第十八条（节选）　实施原址保护的，建设单位应当事先确定保护措施，保证红色资源保护单位的安全和完整，不得破坏其历史风貌。
对应履行行为与禁止行为
-/
def check_af3e5da15d36_18 : Rule :=
  ⟨"实施原址保护的，建设单位", "事先确定保护措施，保证红色资源保护单位的安全和完整", "破坏其历史风貌"⟩
theorem rule_af3e5da15d36_18 (e : Evidence) :
    (review check_af3e5da15d36_18 e = .bothMet ↔
      e.scope check_af3e5da15d36_18.context = .yes ∧ e.linked = .yes ∧
      e.performed check_af3e5da15d36_18.required = .yes ∧ e.occurred check_af3e5da15d36_18.forbidden = .no) ∧
    (review check_af3e5da15d36_18 e = .bothFailed ↔
      e.scope check_af3e5da15d36_18.context = .yes ∧ e.linked = .yes ∧
      e.performed check_af3e5da15d36_18.required = .no ∧ e.occurred check_af3e5da15d36_18.forbidden = .yes) :=
  outcomes check_af3e5da15d36_18 e
example : tests check_af3e5da15d36_18 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
