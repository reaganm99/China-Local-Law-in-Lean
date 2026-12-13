import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第二十四条（节选）　取得排污许可证的单位应当按照排污许可证载明的环境管理要求进行生产经营活动，不得超过许可的种类、数量和浓度等排放大气污染物。
对应履行行为与禁止行为
-/
def check_cb6296618fdc_24 : Rule :=
  ⟨"取得排污许可证的单位", "按照排污许可证载明的环境管理要求进行生产经营活动", "超过许可的种类、数量和浓度等排放大气污染物"⟩
theorem rule_cb6296618fdc_24 (e : Evidence) :
    (review check_cb6296618fdc_24 e = .bothMet ↔
      e.scope check_cb6296618fdc_24.context = .yes ∧ e.linked = .yes ∧
      e.performed check_cb6296618fdc_24.required = .yes ∧ e.occurred check_cb6296618fdc_24.forbidden = .no) ∧
    (review check_cb6296618fdc_24 e = .bothFailed ↔
      e.scope check_cb6296618fdc_24.context = .yes ∧ e.linked = .yes ∧
      e.performed check_cb6296618fdc_24.required = .no ∧ e.occurred check_cb6296618fdc_24.forbidden = .yes) :=
  outcomes check_cb6296618fdc_24 e
example : tests check_cb6296618fdc_24 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
