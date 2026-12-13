import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《西宁市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe940a3fbf
原文节选
第七条（节选）　市城建档案馆负责市区内城建档案的日常管理工作。
同一办理主体的机构身份与职责记录
-/
def check_a064dd8dea17_7 : Rule :=
  ⟨"市城建档案馆", "市区内城建档案的日常管理工作", .responsible⟩
theorem rule_a064dd8dea17_7 (e : Evidence) :
    review check_a064dd8dea17_7 e = finding check_a064dd8dea17_7.role true ↔ e.sameCase = true ∧
    e.identity check_a064dd8dea17_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a064dd8dea17_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a064dd8dea17_7.office check_a064dd8dea17_7.remit = .yes :=
  seen_iff check_a064dd8dea17_7 e
example : tests check_a064dd8dea17_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
