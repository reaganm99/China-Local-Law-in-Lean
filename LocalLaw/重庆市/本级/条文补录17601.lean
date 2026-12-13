import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《重庆市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
原文节选
第七条（节选）　司法行政部门负责强制隔离戒毒执行、戒毒康复场所管理、依法向戒毒人员提供法律服务以及对社区戒毒、社区康复提供指导。
同一办理主体的机构身份与职责记录
-/
def check_ed1e06f43f4a_7 : Rule :=
  ⟨"司法行政部门", "强制隔离戒毒执行、戒毒康复场所管理、依法向戒毒人员提供法律服务以及对社区戒毒、社区康复提供指导", .responsible⟩
theorem rule_ed1e06f43f4a_7 (e : Evidence) :
    review check_ed1e06f43f4a_7 e = finding check_ed1e06f43f4a_7.role true ↔ e.sameCase = true ∧
    e.identity check_ed1e06f43f4a_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ed1e06f43f4a_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ed1e06f43f4a_7.office check_ed1e06f43f4a_7.remit = .yes :=
  seen_iff check_ed1e06f43f4a_7 e
example : tests check_ed1e06f43f4a_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
