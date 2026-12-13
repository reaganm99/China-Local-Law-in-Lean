import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第四十四条（节选）　国家机关、企业事业单位和其他组织可以通过“文明行为周”“文明行为月”等方式开展文明行为专项活动。
机构身份与可选事项记录
-/
def check_a3288ac936e8_44 : Rule :=
  ⟨"国家机关、企业事业单位和其他组织", "通过“文明行为周”“文明行为月”等方式开展文明行为专项活动", .permission⟩
theorem rule_a3288ac936e8_44 (e : Evidence) :
    review check_a3288ac936e8_44 e = finding check_a3288ac936e8_44.role true ↔ e.sameCase = true ∧
    e.identity check_a3288ac936e8_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a3288ac936e8_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a3288ac936e8_44.office check_a3288ac936e8_44.remit = .yes :=
  seen_iff check_a3288ac936e8_44 e
example : tests check_a3288ac936e8_44 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
