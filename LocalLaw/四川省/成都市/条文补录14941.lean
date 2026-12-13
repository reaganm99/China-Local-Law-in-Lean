import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文节选
第六条（节选）　市卫生健康主管部门负责全市社会急救医疗的监督管理工作和本条例的组织实施，区（市）县卫生健康主管部门在市卫生健康主管部门指导下负责本辖区社会急救医疗的监督管理工作。
明示公共机构与工作事项核对
-/
def check_584a32c36a02_6 : Rule :=
  ⟨"市卫生健康主管部门", "负责全市社会急救医疗的监督管理工作和本条例的组织实施，区（市）县卫生健康主管部门在市卫生健康主管部门指导下负责本辖区社会急救医疗的监督管理工作", .responsible⟩
theorem rule_584a32c36a02_6 (e : Evidence) :
    review check_584a32c36a02_6 e = finding check_584a32c36a02_6.role true ↔ e.sameCase = true ∧
    e.identity check_584a32c36a02_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_584a32c36a02_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_584a32c36a02_6.office check_584a32c36a02_6.remit = .yes :=
  seen_iff check_584a32c36a02_6 e
example : tests check_584a32c36a02_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
