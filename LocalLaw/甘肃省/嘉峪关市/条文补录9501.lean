import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第六十七条（节选）　专业运营单位对专业设施设备进行维修、养护和更新改造，进入物业服务管理区域的，业主、物业使用人和物业服务人应当予以配合，不得以任何方式阻挠、妨碍其正常作业。
对应履行行为与禁止行为
-/
def check_7aabbf2f887c_67 : Rule :=
  ⟨"专业运营单位对专业设施设备进行维修、养护和更新改造，进入物业服务管理区域的，业主、物业使用人和物业服务人", "予以配合", "以任何方式阻挠、妨碍其正常作业"⟩
theorem rule_7aabbf2f887c_67 (e : Evidence) :
    (review check_7aabbf2f887c_67 e = .bothMet ↔
      e.scope check_7aabbf2f887c_67.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7aabbf2f887c_67.required = .yes ∧ e.occurred check_7aabbf2f887c_67.forbidden = .no) ∧
    (review check_7aabbf2f887c_67 e = .bothFailed ↔
      e.scope check_7aabbf2f887c_67.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7aabbf2f887c_67.required = .no ∧ e.occurred check_7aabbf2f887c_67.forbidden = .yes) :=
  outcomes check_7aabbf2f887c_67 e
example : tests check_7aabbf2f887c_67 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
