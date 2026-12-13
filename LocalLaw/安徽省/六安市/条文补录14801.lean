import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《六安市饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6
原文节选
第四条（节选）　淠史杭灌区和大型水库管理机构应当做好饮用水水源环境保护工作，在管理范围内配合有关部门做好饮用水水源环境保护的有关监督管理工作。
机构身份与应办事项记录
-/
def check_6db625576631_4 : Rule :=
  ⟨"淠史杭灌区和大型水库管理机构", "做好饮用水水源环境保护工作，在管理范围内配合有关部门做好饮用水水源环境保护的有关监督管理工作", .duty⟩
theorem rule_6db625576631_4 (e : Evidence) :
    review check_6db625576631_4 e = finding check_6db625576631_4.role true ↔ e.sameCase = true ∧
    e.identity check_6db625576631_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6db625576631_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6db625576631_4.office check_6db625576631_4.remit = .yes :=
  seen_iff check_6db625576631_4 e
example : tests check_6db625576631_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
