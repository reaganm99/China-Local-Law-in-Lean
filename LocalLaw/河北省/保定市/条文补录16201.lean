import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文节选
第九条（节选）　市场监管部门负责对犬只经营活动和收取养犬管理服务费的监督管理工作。
分句明示机构与承办事项
-/
def check_6bfb76cfe082_9 : Rule :=
  ⟨"市场监管部门", "负责对犬只经营活动和收取养犬管理服务费的监督管理工作", .responsible⟩
theorem rule_6bfb76cfe082_9 (e : Evidence) :
    review check_6bfb76cfe082_9 e = finding check_6bfb76cfe082_9.role true ↔ e.sameCase = true ∧
    e.identity check_6bfb76cfe082_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6bfb76cfe082_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6bfb76cfe082_9.office check_6bfb76cfe082_9.remit = .yes :=
  seen_iff check_6bfb76cfe082_9 e
example : tests check_6bfb76cfe082_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
