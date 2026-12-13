import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《衢州市残疾人社会服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e
原文节选
第五条（节选）　市残疾人联合会应当依托一体化智能化公共数据平台，完善“智慧助残”应用，为证件办理、辅具申领、康护病床、就业创业等服务事项提供数字化支撑。
机构身份与应办事项记录
-/
def check_fd92070b0ad0_5 : Rule :=
  ⟨"市残疾人联合会", "依托一体化智能化公共数据平台，完善“智慧助残”应用，为证件办理、辅具申领、康护病床、就业创业等服务事项提供数字化支撑", .duty⟩
theorem rule_fd92070b0ad0_5 (e : Evidence) :
    review check_fd92070b0ad0_5 e = finding check_fd92070b0ad0_5.role true ↔ e.sameCase = true ∧
    e.identity check_fd92070b0ad0_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fd92070b0ad0_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fd92070b0ad0_5.office check_fd92070b0ad0_5.remit = .yes :=
  seen_iff check_fd92070b0ad0_5 e
example : tests check_fd92070b0ad0_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
