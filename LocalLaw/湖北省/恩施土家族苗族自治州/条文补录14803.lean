import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第五条（节选）　州、县（市）住房城乡建设主管部门会同文化和旅游主管部门负责传统村落保护和利用的统一管理，民族事务主管部门会同文化和旅游主管部门负责民族村寨保护和利用的统一管理，其他相关部门根据各自职责负责传统村落、民族村寨的保护和利用工作。
机构身份与职责记录
-/
def check_d877b82cdf5d_5 : Rule :=
  ⟨"州、县（市）住房城乡建设主管部门会同文化和旅游主管部门", "传统村落保护和利用的统一管理，民族事务主管部门会同文化和旅游主管部门负责民族村寨保护和利用的统一管理，其他相关部门根据各自职责负责传统村落、民族村寨的保护和利用工作", .responsible⟩
theorem rule_d877b82cdf5d_5 (e : Evidence) :
    review check_d877b82cdf5d_5 e = finding check_d877b82cdf5d_5.role true ↔ e.sameCase = true ∧
    e.identity check_d877b82cdf5d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d877b82cdf5d_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d877b82cdf5d_5.office check_d877b82cdf5d_5.remit = .yes :=
  seen_iff check_d877b82cdf5d_5 e
example : tests check_d877b82cdf5d_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
