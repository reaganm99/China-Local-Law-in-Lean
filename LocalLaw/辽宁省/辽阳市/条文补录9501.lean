import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
原文节选
第三十条（节选）　利用不可移动文物从事旅游观光、宗教活动，举办大型活动，拍摄电影电视节目等，应当不改变文物原状，保护建筑物及其附属物的安全，不得损毁、改建、添建或者拆除不可移动文物。
对应履行行为与禁止行为
-/
def check_43395950b01d_30 : Rule :=
  ⟨"利用不可移动文物从事旅游观光、宗教活动，举办大型活动，拍摄电影电视节目等，", "不改变文物原状，保护建筑物及其附属物的安全", "损毁、改建、添建或者拆除不可移动文物"⟩
theorem rule_43395950b01d_30 (e : Evidence) :
    (review check_43395950b01d_30 e = .bothMet ↔
      e.scope check_43395950b01d_30.context = .yes ∧ e.linked = .yes ∧
      e.performed check_43395950b01d_30.required = .yes ∧ e.occurred check_43395950b01d_30.forbidden = .no) ∧
    (review check_43395950b01d_30 e = .bothFailed ↔
      e.scope check_43395950b01d_30.context = .yes ∧ e.linked = .yes ∧
      e.performed check_43395950b01d_30.required = .no ∧ e.occurred check_43395950b01d_30.forbidden = .yes) :=
  outcomes check_43395950b01d_30 e
example : tests check_43395950b01d_30 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文节选
第十九条（节选）　在保护范围内进行建设活动，应当保持与传统格局、历史风貌、空间尺度相协调，不得改变与其相依存的自然景观和环境。
对应履行行为与禁止行为
-/
def check_645ab9e87136_19 : Rule :=
  ⟨"在保护范围内进行建设活动，", "保持与传统格局、历史风貌、空间尺度相协调", "改变与其相依存的自然景观和环境"⟩
theorem rule_645ab9e87136_19 (e : Evidence) :
    (review check_645ab9e87136_19 e = .bothMet ↔
      e.scope check_645ab9e87136_19.context = .yes ∧ e.linked = .yes ∧
      e.performed check_645ab9e87136_19.required = .yes ∧ e.occurred check_645ab9e87136_19.forbidden = .no) ∧
    (review check_645ab9e87136_19 e = .bothFailed ↔
      e.scope check_645ab9e87136_19.context = .yes ∧ e.linked = .yes ∧
      e.performed check_645ab9e87136_19.required = .no ∧ e.occurred check_645ab9e87136_19.forbidden = .yes) :=
  outcomes check_645ab9e87136_19 e
example : tests check_645ab9e87136_19 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
