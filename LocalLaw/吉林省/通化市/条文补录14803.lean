import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第十七条（节选）　市、县（市）人民政府城乡规划主管部门应当会同农房建设主管部门组织制定农房规划建设导则和通用图集，用于指导农房建设。
机构身份与应办事项记录
-/
def check_b6e1b55a61ba_17 : Rule :=
  ⟨"市、县（市）人民政府城乡规划主管部门", "会同农房建设主管部门组织制定农房规划建设导则和通用图集，用于指导农房建设", .duty⟩
theorem rule_b6e1b55a61ba_17 (e : Evidence) :
    review check_b6e1b55a61ba_17 e = finding check_b6e1b55a61ba_17.role true ↔ e.sameCase = true ∧
    e.identity check_b6e1b55a61ba_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b6e1b55a61ba_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b6e1b55a61ba_17.office check_b6e1b55a61ba_17.remit = .yes :=
  seen_iff check_b6e1b55a61ba_17 e
example : tests check_b6e1b55a61ba_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第四十条（节选）　市、县（市）城乡规划主管部门应当建立违法建设行为档案，及时将已查处的违法建设行为纳入企业或者个人信用信息系统。
机构身份与应办事项记录
-/
def check_b6e1b55a61ba_40 : Rule :=
  ⟨"市、县（市）城乡规划主管部门", "建立违法建设行为档案，及时将已查处的违法建设行为纳入企业或者个人信用信息系统", .duty⟩
theorem rule_b6e1b55a61ba_40 (e : Evidence) :
    review check_b6e1b55a61ba_40 e = finding check_b6e1b55a61ba_40.role true ↔ e.sameCase = true ∧
    e.identity check_b6e1b55a61ba_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b6e1b55a61ba_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b6e1b55a61ba_40.office check_b6e1b55a61ba_40.remit = .yes :=
  seen_iff check_b6e1b55a61ba_40 e
example : tests check_b6e1b55a61ba_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
