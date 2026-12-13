import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《邯郸市水网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4
原文节选
第八条（节选）　市级水网管理单位负责与水网水源供水单位签订年度供用水合同。
机构身份与职责记录
-/
def check_f6018a5a9fe2_8 : Rule :=
  ⟨"市级水网管理单位", "与水网水源供水单位签订年度供用水合同", .responsible⟩
theorem rule_f6018a5a9fe2_8 (e : Evidence) :
    review check_f6018a5a9fe2_8 e = finding check_f6018a5a9fe2_8.role true ↔ e.sameCase = true ∧
    e.identity check_f6018a5a9fe2_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f6018a5a9fe2_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f6018a5a9fe2_8.office check_f6018a5a9fe2_8.remit = .yes :=
  seen_iff check_f6018a5a9fe2_8 e
example : tests check_f6018a5a9fe2_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
