import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第六十三条（节选）　物业服务人按照合同约定、业主共同决定等需要退出物业管理区域的，应当在退出物业管理区域前三十日内在物业管理区域显著位置公示，履行法律、法规规定和合同约定的交接、告知等义务，完成退出程序，不得拒绝退出。
对应履行行为与禁止行为
-/
def check_82d30cd49249_63 : Rule :=
  ⟨"物业服务人按照合同约定、业主共同决定等需要退出物业管理区域的，", "在退出物业管理区域前三十日内在物业管理区域显著位置公示，履行法律、法规规定和合同约定的交接、告知等义务，完成退出程序", "拒绝退出"⟩
theorem rule_82d30cd49249_63 (e : Evidence) :
    (review check_82d30cd49249_63 e = .bothMet ↔
      e.scope check_82d30cd49249_63.context = .yes ∧ e.linked = .yes ∧
      e.performed check_82d30cd49249_63.required = .yes ∧ e.occurred check_82d30cd49249_63.forbidden = .no) ∧
    (review check_82d30cd49249_63 e = .bothFailed ↔
      e.scope check_82d30cd49249_63.context = .yes ∧ e.linked = .yes ∧
      e.performed check_82d30cd49249_63.required = .no ∧ e.occurred check_82d30cd49249_63.forbidden = .yes) :=
  outcomes check_82d30cd49249_63 e
example : tests check_82d30cd49249_63 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
