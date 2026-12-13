import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《黑河市寒区试车产业服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf
原文节选
第十六条（节选）　寒区试车产业主管部门负责为试车单位、试车服务机构提供代办试验车辆临时行驶车号牌、试车服务机构登记、试车产业建设项目审批等服务，协调解决试车单位、试车服务机构在生产生活中遇到的交通、住宿、汽车维修等问题。
机构身份与职责记录
-/
def check_886aef6abb1e_16 : Rule :=
  ⟨"寒区试车产业主管部门", "为试车单位、试车服务机构提供代办试验车辆临时行驶车号牌、试车服务机构登记、试车产业建设项目审批等服务，协调解决试车单位、试车服务机构在生产生活中遇到的交通、住宿、汽车维修等问题", .responsible⟩
theorem rule_886aef6abb1e_16 (e : Evidence) :
    review check_886aef6abb1e_16 e = finding check_886aef6abb1e_16.role true ↔ e.sameCase = true ∧
    e.identity check_886aef6abb1e_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_886aef6abb1e_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_886aef6abb1e_16.office check_886aef6abb1e_16.remit = .yes :=
  seen_iff check_886aef6abb1e_16 e
example : tests check_886aef6abb1e_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
