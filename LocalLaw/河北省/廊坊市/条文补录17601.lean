import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第十条（节选）　急救中心可以独立设立或者依托医疗机构设立。
同一办理主体的机构身份与可选事项记录
-/
def check_47fff0524dc5_10 : Rule :=
  ⟨"急救中心", "独立设立或者依托医疗机构设立", .permission⟩
theorem rule_47fff0524dc5_10 (e : Evidence) :
    review check_47fff0524dc5_10 e = finding check_47fff0524dc5_10.role true ↔ e.sameCase = true ∧
    e.identity check_47fff0524dc5_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_47fff0524dc5_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_47fff0524dc5_10.office check_47fff0524dc5_10.remit = .yes :=
  seen_iff check_47fff0524dc5_10 e
example : tests check_47fff0524dc5_10 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
