import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第二十三条（节选）　市人民政府向市人民代表大会及其常务委员会提出的法规案，涉及两个以上部门行政管理权限、执法主体的职责划分或者其他重大问题有分歧意见的，应当协调做好相关职能部门的工作。
条件履责分支核对
-/
def check_14fac2b78656_23 : Rule := ⟨"市人民政府向市人民代表大会及其常务委员会提出的法规案，涉及两个以上部门行政管理权限、执法主体的职责划分或者其他重大问题有分歧意见的", .caseFact, "", .duty, "协调做好相关职能部门的工作"⟩
theorem rule_14fac2b78656_23 (e : Evidence) :
    favorable (review check_14fac2b78656_23 e) ↔ supported check_14fac2b78656_23 e :=
  review_iff check_14fac2b78656_23 e
example : tests check_14fac2b78656_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《中卫市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a2afb6a00bd
原文节选
第十八条（节选）　市、县（区）人民政府及其有关部门在制定涉及清水河流域保护的政策、编制规划时，应当加强与吴忠市、固原市同级人民政府及有关部门的沟通协调，协同推进清水河流域生态保护。
当时履责分支核对
-/
def check_0c516cd0c8c6_18 : Rule := ⟨"市、县（区）人民政府及其有关部门在制定涉及清水河流域保护的政策、编制规划时", .atEvent, "", .duty, "加强与吴忠市、固原市同级人民政府及有关部门的沟通协调，协同推进清水河流域生态保护"⟩
theorem rule_0c516cd0c8c6_18 (e : Evidence) :
    favorable (review check_0c516cd0c8c6_18 e) ↔ supported check_0c516cd0c8c6_18 e :=
  review_iff check_0c516cd0c8c6_18 e
example : tests check_0c516cd0c8c6_18 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
