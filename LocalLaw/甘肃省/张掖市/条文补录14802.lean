import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第四条（节选）　市、县区城市管理综合执法部门负责非机动车的停放管理，擅自占用、挖掘城市道路违法行为的查处等工作。
机构身份与职责记录
-/
def check_36941edfa4e5_4 : Rule :=
  ⟨"市、县区城市管理综合执法部门", "非机动车的停放管理，擅自占用、挖掘城市道路违法行为的查处等工作", .responsible⟩
theorem rule_36941edfa4e5_4 (e : Evidence) :
    review check_36941edfa4e5_4 e = finding check_36941edfa4e5_4.role true ↔ e.sameCase = true ∧
    e.identity check_36941edfa4e5_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_36941edfa4e5_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_36941edfa4e5_4.office check_36941edfa4e5_4.remit = .yes :=
  seen_iff check_36941edfa4e5_4 e
example : tests check_36941edfa4e5_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
