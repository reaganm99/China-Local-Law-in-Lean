import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第三十六条（节选）　市人民政府统筹全市创新资源、优化创新布局，科学规划建设沿江科创带，打造带动上下游、辐射长三角的沿江创新发展战略支点。
明示公共机构与工作事项核对
-/
def check_84f95c50e780_36 : Rule :=
  ⟨"市人民政府", "统筹全市创新资源、优化创新布局，科学规划建设沿江科创带，打造带动上下游、辐射长三角的沿江创新发展战略支点", .responsible⟩
theorem rule_84f95c50e780_36 (e : Evidence) :
    review check_84f95c50e780_36 e = finding check_84f95c50e780_36.role true ↔ e.sameCase = true ∧
    e.identity check_84f95c50e780_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84f95c50e780_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84f95c50e780_36.office check_84f95c50e780_36.remit = .yes :=
  seen_iff check_84f95c50e780_36 e
example : tests check_84f95c50e780_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
