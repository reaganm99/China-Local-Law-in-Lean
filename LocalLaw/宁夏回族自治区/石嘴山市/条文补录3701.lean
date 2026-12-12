import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第二十三条（节选）　市人民政府向市人民代表大会及其常务委员会提出的法规案，涉及两个以上部门行政管理权限、执法主体的职责划分或者其他重大问题有分歧意见的，应当协调做好相关职能部门的工作。
条件履责分支核对
-/
def check_0230585ca992_23 : Rule := ⟨"市人民政府向市人民代表大会及其常务委员会提出的法规案，涉及两个以上部门行政管理权限、执法主体的职责划分或者其他重大问题有分歧意见的", .caseFact, "", .duty, "协调做好相关职能部门的工作"⟩
theorem rule_0230585ca992_23 (e : Evidence) :
    favorable (review check_0230585ca992_23 e) ↔ supported check_0230585ca992_23 e :=
  review_iff check_0230585ca992_23 e
example : tests check_0230585ca992_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《石嘴山市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940725430e25f3
原文节选
第九条（节选）　建设项目规划选址、选线审批或者核准时，涉及一般湿地的，应当按照管理权限，征求市、县（区）人民政府自然资源主管部门的意见。
条件履责分支核对
-/
def check_01a1ca8ec1fb_9 : Rule := ⟨"建设项目规划选址、选线审批或者核准时，涉及一般湿地的", .caseFact, "", .duty, "按照管理权限，征求市、县（区）人民政府自然资源主管部门的意见"⟩
theorem rule_01a1ca8ec1fb_9 (e : Evidence) :
    favorable (review check_01a1ca8ec1fb_9 e) ↔ supported check_01a1ca8ec1fb_9 e :=
  review_iff check_01a1ca8ec1fb_9 e
example : tests check_01a1ca8ec1fb_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
