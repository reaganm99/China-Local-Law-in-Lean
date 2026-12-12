import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文节选
第二条（节选）　在本市行政区域内从事工程新建、改建、扩建等活动以及实施对工程质量监督管理的，应当遵守本条例。
条件履责分支核对
-/
def check_8dc7d9afe504_2 : Rule := ⟨"在本市行政区域内从事工程新建、改建、扩建等活动以及实施对工程质量监督管理的", .caseFact, "", .duty, "遵守本条例"⟩
theorem rule_8dc7d9afe504_2 (e : Evidence) :
    favorable (review check_8dc7d9afe504_2 e) ↔ supported check_8dc7d9afe504_2 e :=
  review_iff check_8dc7d9afe504_2 e
example : tests check_8dc7d9afe504_2 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
