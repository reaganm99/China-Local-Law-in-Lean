import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《漳州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
原文节选
第十四条（节选）　因政府进行古城保护利用，单位和个人的合法权益受到损害，造成财产损失的，应当依法给予公平、合理的补偿。
条件履责分支核对
-/
def check_ee2e672cd247_14 : Rule := ⟨"因政府进行古城保护利用，单位和个人的合法权益受到损害，造成财产损失的", .caseFact, "", .duty, "依法给予公平、合理的补偿"⟩
theorem rule_ee2e672cd247_14 (e : Evidence) :
    favorable (review check_ee2e672cd247_14 e) ↔ supported check_ee2e672cd247_14 e :=
  review_iff check_ee2e672cd247_14 e
example : tests check_ee2e672cd247_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
