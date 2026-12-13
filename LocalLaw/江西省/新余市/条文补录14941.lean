import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文节选
第三十六条（节选）　街道办事处等管理机构履行本条例规定的乡（镇）人民政府的有关职责。
明示公共机构与工作事项核对
-/
def check_62e80ebdc2cd_36 : Rule :=
  ⟨"街道办事处等管理机构", "履行本条例规定的乡（镇）人民政府的有关职责", .responsible⟩
theorem rule_62e80ebdc2cd_36 (e : Evidence) :
    review check_62e80ebdc2cd_36 e = finding check_62e80ebdc2cd_36.role true ↔ e.sameCase = true ∧
    e.identity check_62e80ebdc2cd_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_62e80ebdc2cd_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_62e80ebdc2cd_36.office check_62e80ebdc2cd_36.remit = .yes :=
  seen_iff check_62e80ebdc2cd_36 e
example : tests check_62e80ebdc2cd_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
