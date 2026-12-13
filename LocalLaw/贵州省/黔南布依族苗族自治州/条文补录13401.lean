import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《黔南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5
原文节选
第五十三条（节选）　制定机关应当在两个月内将是否修改或者废止的意见向法制委员会和有关专门委员会或者法制工作机构反馈。
机构身份与应办事项记录
-/
def check_e6983cc7edef_53 : Rule :=
  ⟨"制定机关", "在两个月内将是否修改或者废止的意见向法制委员会和有关专门委员会或者法制工作机构反馈", .duty⟩
theorem rule_e6983cc7edef_53 (e : Evidence) :
    review check_e6983cc7edef_53 e = finding check_e6983cc7edef_53.role true ↔ e.sameCase = true ∧
    e.identity check_e6983cc7edef_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e6983cc7edef_53.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e6983cc7edef_53.office check_e6983cc7edef_53.remit = .yes :=
  seen_iff check_e6983cc7edef_53 e
example : tests check_e6983cc7edef_53 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
