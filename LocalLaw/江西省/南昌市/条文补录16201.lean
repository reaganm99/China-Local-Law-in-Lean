import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《南昌市城市防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873a805319e
原文节选
第八条（节选）　县人民政府在市人民政府领导下，负责市城市防洪规划范围内所辖区域的城市防洪工作。
分句明示机构与承办事项
-/
def check_0baf3510cd0c_8 : Rule :=
  ⟨"县人民政府在市人民政府", "领导下，负责市城市防洪规划范围内所辖区域的城市防洪工作", .responsible⟩
theorem rule_0baf3510cd0c_8 (e : Evidence) :
    review check_0baf3510cd0c_8 e = finding check_0baf3510cd0c_8.role true ↔ e.sameCase = true ∧
    e.identity check_0baf3510cd0c_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0baf3510cd0c_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0baf3510cd0c_8.office check_0baf3510cd0c_8.remit = .yes :=
  seen_iff check_0baf3510cd0c_8 e
example : tests check_0baf3510cd0c_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
