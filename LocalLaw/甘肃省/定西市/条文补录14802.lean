import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《定西市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cde38061a0a75
原文节选
第十五条（节选）　市、县（区）红色资源行政主管部门应当对经本级人民政府批准认定的红色资源编制红色资源保护名录，并向社会公布。
机构身份与应办事项记录
-/
def check_36b7e20ad8e0_15 : Rule :=
  ⟨"市、县（区）红色资源行政主管部门", "对经本级人民政府批准认定的红色资源编制红色资源保护名录，并向社会公布", .duty⟩
theorem rule_36b7e20ad8e0_15 (e : Evidence) :
    review check_36b7e20ad8e0_15 e = finding check_36b7e20ad8e0_15.role true ↔ e.sameCase = true ∧
    e.identity check_36b7e20ad8e0_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_36b7e20ad8e0_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_36b7e20ad8e0_15.office check_36b7e20ad8e0_15.remit = .yes :=
  seen_iff check_36b7e20ad8e0_15 e
example : tests check_36b7e20ad8e0_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《定西市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cde38061a0a75
原文节选
第三十一条（节选）　市、县（区）人民政府应当以红色教育培训、红色旅游、红色文化创意等为重点，完善基础设施，打造具有地方特色的红色资源品牌，推广具有红色资源特色的旅游线路、旅游服务和旅游产品。
机构身份与应办事项记录
-/
def check_36b7e20ad8e0_31 : Rule :=
  ⟨"市、县（区）人民政府", "以红色教育培训、红色旅游、红色文化创意等为重点，完善基础设施，打造具有地方特色的红色资源品牌，推广具有红色资源特色的旅游线路、旅游服务和旅游产品", .duty⟩
theorem rule_36b7e20ad8e0_31 (e : Evidence) :
    review check_36b7e20ad8e0_31 e = finding check_36b7e20ad8e0_31.role true ↔ e.sameCase = true ∧
    e.identity check_36b7e20ad8e0_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_36b7e20ad8e0_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_36b7e20ad8e0_31.office check_36b7e20ad8e0_31.remit = .yes :=
  seen_iff check_36b7e20ad8e0_31 e
example : tests check_36b7e20ad8e0_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
