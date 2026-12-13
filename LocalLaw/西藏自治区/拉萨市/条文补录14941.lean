import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第九条（节选）　市、县（区）人民政府及其有关部门依照法定权限，在制定、实施政府资金安排、土地供应、排污指标、公共数据开放、资质许可、标准制定、项目申报、职称评定、评优评先、人力资源等方面的政策措施时，平等对待市场主体。
明示公共机构与工作事项核对
-/
def check_d487ee24f5d7_9 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门", "依照法定权限，在制定、实施政府资金安排、土地供应、排污指标、公共数据开放、资质许可、标准制定、项目申报、职称评定、评优评先、人力资源等方面的政策措施时，平等对待市场主体", .responsible⟩
theorem rule_d487ee24f5d7_9 (e : Evidence) :
    review check_d487ee24f5d7_9 e = finding check_d487ee24f5d7_9.role true ↔ e.sameCase = true ∧
    e.identity check_d487ee24f5d7_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d487ee24f5d7_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d487ee24f5d7_9.office check_d487ee24f5d7_9.remit = .yes :=
  seen_iff check_d487ee24f5d7_9 e
example : tests check_d487ee24f5d7_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《拉萨市古村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a
原文节选
第二十三条（节选）　市、县（区）消防部门按照消防安全管理规定和技术规范要求，做好古村落内的消防安全管理工作。
明示公共机构与工作事项核对
-/
def check_726544264685_23 : Rule :=
  ⟨"市、县（区）消防部门", "按照消防安全管理规定和技术规范要求，做好古村落内的消防安全管理工作", .responsible⟩
theorem rule_726544264685_23 (e : Evidence) :
    review check_726544264685_23 e = finding check_726544264685_23.role true ↔ e.sameCase = true ∧
    e.identity check_726544264685_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_726544264685_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_726544264685_23.office check_726544264685_23.remit = .yes :=
  seen_iff check_726544264685_23 e
example : tests check_726544264685_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
