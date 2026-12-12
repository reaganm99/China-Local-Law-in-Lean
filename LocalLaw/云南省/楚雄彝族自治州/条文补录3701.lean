import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《楚雄彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196578894c46a3d
原文节选
第三十三条（节选）　常务委员会会议审议地方性法规案时，会议工作人员应当全面、准确地记录会议审议的意见，整理形成简报，发送常务委员会会议并分送法制委员会和其他有关委员会。
当时履责分支核对
-/
def check_8758a9f61eb9_33 : Rule := ⟨"常务委员会会议审议地方性法规案时", .atEvent, "会议工作人员", .duty, "全面、准确地记录会议审议的意见，整理形成简报，发送常务委员会会议并分送法制委员会和其他有关委员会"⟩
theorem rule_8758a9f61eb9_33 (e : Evidence) :
    favorable (review check_8758a9f61eb9_33 e) ↔ supported check_8758a9f61eb9_33 e :=
  review_iff check_8758a9f61eb9_33 e
example : tests check_8758a9f61eb9_33 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
