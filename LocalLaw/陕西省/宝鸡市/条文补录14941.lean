import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文节选
第十七条（节选）　市公安交通管理部门会同交通运输主管部门科学合理设定公交专用道专用时段、设置公共交通车辆专用信号灯系统，优先保障公共交通通行。
明示公共机构与工作事项核对
-/
def check_9eb9a0c108b6_17 : Rule :=
  ⟨"市公安交通管理部门", "会同交通运输主管部门科学合理设定公交专用道专用时段、设置公共交通车辆专用信号灯系统，优先保障公共交通通行", .responsible⟩
theorem rule_9eb9a0c108b6_17 (e : Evidence) :
    review check_9eb9a0c108b6_17 e = finding check_9eb9a0c108b6_17.role true ↔ e.sameCase = true ∧
    e.identity check_9eb9a0c108b6_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9eb9a0c108b6_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9eb9a0c108b6_17.office check_9eb9a0c108b6_17.remit = .yes :=
  seen_iff check_9eb9a0c108b6_17 e
example : tests check_9eb9a0c108b6_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
