import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第四条（节选）　制定地方性法规，应当从国家整体利益出发，维护社会主义法制的统一和尊严，不得同宪法、法律、行政法规和本省的地方性法规相抵触。
对应履行行为与禁止行为
-/
def check_7c2358d84109_4 : Rule :=
  ⟨"制定地方性法规，", "从国家整体利益出发，维护社会主义法制的统一和尊严", "同宪法、法律、行政法规和本省的地方性法规相抵触"⟩
theorem rule_7c2358d84109_4 (e : Evidence) :
    (review check_7c2358d84109_4 e = .bothMet ↔
      e.scope check_7c2358d84109_4.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7c2358d84109_4.required = .yes ∧ e.occurred check_7c2358d84109_4.forbidden = .no) ∧
    (review check_7c2358d84109_4 e = .bothFailed ↔
      e.scope check_7c2358d84109_4.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7c2358d84109_4.required = .no ∧ e.occurred check_7c2358d84109_4.forbidden = .yes) :=
  outcomes check_7c2358d84109_4 e
example : tests check_7c2358d84109_4 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第十六条（节选）　建设单位无偿配置的物业服务用房应当为地面以上能够使用的房间，具备水、电、通风、采光、简单装修等使用条件，且设有服务厅、办公用房、卫生间等，依法属于全体业主共有，不得擅自改变用途。
对应履行行为与禁止行为
-/
def check_72c390d7a7aa_16 : Rule :=
  ⟨"建设单位无偿配置的物业服务用房", "为地面以上能够使用的房间，具备水、电、通风、采光、简单装修等使用条件，且设有服务厅、办公用房、卫生间等，依法属于全体业主共有", "擅自改变用途"⟩
theorem rule_72c390d7a7aa_16 (e : Evidence) :
    (review check_72c390d7a7aa_16 e = .bothMet ↔
      e.scope check_72c390d7a7aa_16.context = .yes ∧ e.linked = .yes ∧
      e.performed check_72c390d7a7aa_16.required = .yes ∧ e.occurred check_72c390d7a7aa_16.forbidden = .no) ∧
    (review check_72c390d7a7aa_16 e = .bothFailed ↔
      e.scope check_72c390d7a7aa_16.context = .yes ∧ e.linked = .yes ∧
      e.performed check_72c390d7a7aa_16.required = .no ∧ e.occurred check_72c390d7a7aa_16.forbidden = .yes) :=
  outcomes check_72c390d7a7aa_16 e
example : tests check_72c390d7a7aa_16 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
