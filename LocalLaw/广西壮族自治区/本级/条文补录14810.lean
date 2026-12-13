import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第四十一条（节选）　对恶意中伤、诬告陷害，干扰经济社会发展的，应当依法追究责任；
条件履责分支核对
-/
def check_589507efeda6_41 : Rule := ⟨"对恶意中伤、诬告陷害，干扰经济社会发展的", .caseFact, "", .duty, "依法追究责任"⟩
theorem rule_589507efeda6_41 (e : Evidence) :
    favorable (review check_589507efeda6_41 e) ↔ supported check_589507efeda6_41 e :=
  review_iff check_589507efeda6_41 e
example : tests check_589507efeda6_41 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
