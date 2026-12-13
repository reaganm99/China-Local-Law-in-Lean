import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第六条（节选）　市、县（市）区人民政府应急管理部门依法对本行政区域内的安全生产工作实施综合监督管理，指导协调、监督检查、巡查考核本级人民政府有关部门和下级人民政府的安全生产工作。
明示公共机构与工作事项核对
-/
def check_df78ac8642fc_6 : Rule :=
  ⟨"市、县（市）区人民政府应急管理部门", "依法对本行政区域内的安全生产工作实施综合监督管理，指导协调、监督检查、巡查考核本级人民政府有关部门和下级人民政府的安全生产工作", .responsible⟩
theorem rule_df78ac8642fc_6 (e : Evidence) :
    review check_df78ac8642fc_6 e = finding check_df78ac8642fc_6.role true ↔ e.sameCase = true ∧
    e.identity check_df78ac8642fc_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_df78ac8642fc_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_df78ac8642fc_6.office check_df78ac8642fc_6.remit = .yes :=
  seen_iff check_df78ac8642fc_6 e
example : tests check_df78ac8642fc_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
