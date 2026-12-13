import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处负责做好本辖区内神头泉域水资源保护工作。
机构身份与职责记录
-/
def check_06ea2ab4fc2d_6 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "做好本辖区内神头泉域水资源保护工作", .responsible⟩
theorem rule_06ea2ab4fc2d_6 (e : Evidence) :
    review check_06ea2ab4fc2d_6 e = finding check_06ea2ab4fc2d_6.role true ↔ e.sameCase = true ∧
    e.identity check_06ea2ab4fc2d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_06ea2ab4fc2d_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_06ea2ab4fc2d_6.office check_06ea2ab4fc2d_6.remit = .yes :=
  seen_iff check_06ea2ab4fc2d_6 e
example : tests check_06ea2ab4fc2d_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
