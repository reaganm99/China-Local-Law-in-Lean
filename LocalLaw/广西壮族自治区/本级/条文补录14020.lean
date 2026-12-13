import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第八条（节选）　对探索中出现失误或者偏差，符合规定条件的，可以予以免除或者减轻责任。
条件授权分支核对
-/
def check_07de1756cc35_8 : Rule := ⟨"对探索中出现失误或者偏差，符合规定条件的", .caseFact, "", .permission, "予以免除或者减轻责任"⟩
theorem rule_07de1756cc35_8 (e : Evidence) :
    favorable (review check_07de1756cc35_8 e) ↔ supported check_07de1756cc35_8 e :=
  review_iff check_07de1756cc35_8 e
example : tests check_07de1756cc35_8 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
