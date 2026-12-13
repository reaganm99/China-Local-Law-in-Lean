import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第七条（节选）　农贸市场所在地街道办事处、乡（镇）人民政府负责督促辖区内农贸市场开办者落实经营管理责任，协助有关部门做好农贸市场管理工作。
机构身份与职责记录
-/
def check_738bdd90df0a_7 : Rule :=
  ⟨"农贸市场所在地街道办事处、乡（镇）人民政府", "督促辖区内农贸市场开办者落实经营管理责任，协助有关部门做好农贸市场管理工作", .responsible⟩
theorem rule_738bdd90df0a_7 (e : Evidence) :
    review check_738bdd90df0a_7 e = finding check_738bdd90df0a_7.role true ↔ e.sameCase = true ∧
    e.identity check_738bdd90df0a_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_738bdd90df0a_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_738bdd90df0a_7.office check_738bdd90df0a_7.remit = .yes :=
  seen_iff check_738bdd90df0a_7 e
example : tests check_738bdd90df0a_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
