import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第二十一条（节选）　河道建设与整治应当注重保留和延续河道历史风貌，维持河道的自然形态和河势稳定，恢复和改善河道的综合功能，保护和修复河道生态系统，防止水土流失和河道淤积，不得任意改变原有河道岸线。
对应履行行为与禁止行为
-/
def check_9009cfd5370c_21 : Rule :=
  ⟨"河道建设与整治", "注重保留和延续河道历史风貌，维持河道的自然形态和河势稳定，恢复和改善河道的综合功能，保护和修复河道生态系统，防止水土流失和河道淤积", "任意改变原有河道岸线"⟩
theorem rule_9009cfd5370c_21 (e : Evidence) :
    (review check_9009cfd5370c_21 e = .bothMet ↔
      e.scope check_9009cfd5370c_21.context = .yes ∧ e.linked = .yes ∧
      e.performed check_9009cfd5370c_21.required = .yes ∧ e.occurred check_9009cfd5370c_21.forbidden = .no) ∧
    (review check_9009cfd5370c_21 e = .bothFailed ↔
      e.scope check_9009cfd5370c_21.context = .yes ∧ e.linked = .yes ∧
      e.performed check_9009cfd5370c_21.required = .no ∧ e.occurred check_9009cfd5370c_21.forbidden = .yes) :=
  outcomes check_9009cfd5370c_21 e
example : tests check_9009cfd5370c_21 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第三十条（节选）　轨道交通经营单位利用轨道交通设施设备发布广告的内容应当合法、真实，符合社会主义核心价值观的要求，不得违背公序良俗。
对应履行行为与禁止行为
-/
def check_29712bb6cde3_30 : Rule :=
  ⟨"轨道交通经营单位利用轨道交通设施设备发布广告的内容", "合法、真实，符合社会主义核心价值观的要求", "违背公序良俗"⟩
theorem rule_29712bb6cde3_30 (e : Evidence) :
    (review check_29712bb6cde3_30 e = .bothMet ↔
      e.scope check_29712bb6cde3_30.context = .yes ∧ e.linked = .yes ∧
      e.performed check_29712bb6cde3_30.required = .yes ∧ e.occurred check_29712bb6cde3_30.forbidden = .no) ∧
    (review check_29712bb6cde3_30 e = .bothFailed ↔
      e.scope check_29712bb6cde3_30.context = .yes ∧ e.linked = .yes ∧
      e.performed check_29712bb6cde3_30.required = .no ∧ e.occurred check_29712bb6cde3_30.forbidden = .yes) :=
  outcomes check_29712bb6cde3_30 e
example : tests check_29712bb6cde3_30 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
