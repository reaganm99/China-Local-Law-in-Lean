import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第十六条（节选）　企业事业单位应当根据重污染天气应对预案的要求，编制重污染天气应对响应操作方案，并按照规定执行相应的应对措施。
机构身份与应办事项记录
-/
def check_e9af02c37e22_16 : Rule :=
  ⟨"企业事业单位", "根据重污染天气应对预案的要求，编制重污染天气应对响应操作方案，并按照规定执行相应的应对措施", .duty⟩
theorem rule_e9af02c37e22_16 (e : Evidence) :
    review check_e9af02c37e22_16 e = finding check_e9af02c37e22_16.role true ↔ e.sameCase = true ∧
    e.identity check_e9af02c37e22_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e9af02c37e22_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e9af02c37e22_16.office check_e9af02c37e22_16.remit = .yes :=
  seen_iff check_e9af02c37e22_16 e
example : tests check_e9af02c37e22_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第十三条（节选）　市、县（区）人民政府文化和旅游主管部门应当建立红色文化物质资源保存数据库。
机构身份与应办事项记录
-/
def check_8f262eb76525_13 : Rule :=
  ⟨"市、县（区）人民政府文化和旅游主管部门", "建立红色文化物质资源保存数据库", .duty⟩
theorem rule_8f262eb76525_13 (e : Evidence) :
    review check_8f262eb76525_13 e = finding check_8f262eb76525_13.role true ↔ e.sameCase = true ∧
    e.identity check_8f262eb76525_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8f262eb76525_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8f262eb76525_13.office check_8f262eb76525_13.remit = .yes :=
  seen_iff check_8f262eb76525_13 e
example : tests check_8f262eb76525_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
