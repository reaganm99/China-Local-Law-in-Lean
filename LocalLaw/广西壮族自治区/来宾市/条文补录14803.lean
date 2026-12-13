import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《来宾市城市二次供水管理条例（试行）》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0a3de1879d3
原文节选
第六条（节选）　市城市管理主管部门负责市城市规划区内城市二次供水的监督管理，指导县（市、区）做好城市二次供水管理工作。
机构身份与职责记录
-/
def check_e378c312b932_6 : Rule :=
  ⟨"市城市管理主管部门", "市城市规划区内城市二次供水的监督管理，指导县（市、区）做好城市二次供水管理工作", .responsible⟩
theorem rule_e378c312b932_6 (e : Evidence) :
    review check_e378c312b932_6 e = finding check_e378c312b932_6.role true ↔ e.sameCase = true ∧
    e.identity check_e378c312b932_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e378c312b932_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e378c312b932_6.office check_e378c312b932_6.remit = .yes :=
  seen_iff check_e378c312b932_6 e
example : tests check_e378c312b932_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
