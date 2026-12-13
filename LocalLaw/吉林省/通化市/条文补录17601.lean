import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第五十一条（节选）　市政排水部门负责化粪池以外排水设施的维修、养护。
同一办理主体的机构身份与职责记录
-/
def check_60b93c32470a_51 : Rule :=
  ⟨"市政排水部门", "化粪池以外排水设施的维修、养护", .responsible⟩
theorem rule_60b93c32470a_51 (e : Evidence) :
    review check_60b93c32470a_51 e = finding check_60b93c32470a_51.role true ↔ e.sameCase = true ∧
    e.identity check_60b93c32470a_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_60b93c32470a_51.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_60b93c32470a_51.office check_60b93c32470a_51.remit = .yes :=
  seen_iff check_60b93c32470a_51 e
example : tests check_60b93c32470a_51 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
