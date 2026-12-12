import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第四十三条（节选）　非规模化畜禽养殖的，应当保持饲养场地卫生，防止畜禽粪便、尸体和污水等废弃物污染环境。
条件履责分支核对
-/
def check_0ed34c737008_43 : Rule := ⟨"非规模化畜禽养殖的", .caseFact, "", .duty, "保持饲养场地卫生，防止畜禽粪便、尸体和污水等废弃物污染环境"⟩
theorem rule_0ed34c737008_43 (e : Evidence) :
    favorable (review check_0ed34c737008_43 e) ↔ supported check_0ed34c737008_43 e :=
  review_iff check_0ed34c737008_43 e
example : tests check_0ed34c737008_43 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
