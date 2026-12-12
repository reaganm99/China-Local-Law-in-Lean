import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文节选
第十六条（节选）　工程建设项目的附属绿化工程设计方案，按照基本建设程序审批时，城镇绿化行政主管部门应当参加审查。
当时履责分支核对
-/
def check_841d63c6c2e1_16 : Rule := ⟨"工程建设项目的附属绿化工程设计方案，按照基本建设程序审批时", .atEvent, "城镇绿化行政主管部门", .duty, "参加审查"⟩
theorem rule_841d63c6c2e1_16 (e : Evidence) :
    favorable (review check_841d63c6c2e1_16 e) ↔ supported check_841d63c6c2e1_16 e :=
  review_iff check_841d63c6c2e1_16 e
example : tests check_841d63c6c2e1_16 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
原文节选
第四十条（节选）　森林火灾扑灭后，承担森林火灾保险的保险机构应当按照有关规定，及时查勘定损，按照理赔标准进行赔付。
事后履责分支核对
-/
def check_0fb1064fbee3_40 : Rule := ⟨"森林火灾扑灭后", .after, "承担森林火灾保险的保险机构", .duty, "按照有关规定，及时查勘定损，按照理赔标准进行赔付"⟩
theorem rule_0fb1064fbee3_40 (e : Evidence) :
    favorable (review check_0fb1064fbee3_40 e) ↔ supported check_0fb1064fbee3_40 e :=
  review_iff check_0fb1064fbee3_40 e
example : tests check_0fb1064fbee3_40 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第十八条（节选）　市、县（市、区）人民政府编制国土空间规划和旅游发展规划，实施土地、房屋征收涉及革命遗址的，有关部门应当按照保护级别征求同级文化和旅游行政部门或者退役军人事务行政部门的意见。
条件履责分支核对
-/
def check_5db6512e4cd0_18 : Rule := ⟨"市、县（市、区）人民政府编制国土空间规划和旅游发展规划，实施土地、房屋征收涉及革命遗址的", .caseFact, "有关部门", .duty, "按照保护级别征求同级文化和旅游行政部门或者退役军人事务行政部门的意见"⟩
theorem rule_5db6512e4cd0_18 (e : Evidence) :
    favorable (review check_5db6512e4cd0_18 e) ↔ supported check_5db6512e4cd0_18 e :=
  review_iff check_5db6512e4cd0_18 e
example : tests check_5db6512e4cd0_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
