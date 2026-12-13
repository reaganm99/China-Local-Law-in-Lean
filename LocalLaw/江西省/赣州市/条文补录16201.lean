import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文节选
第五条（节选）　市、县（市、区）市场监督管理部门负责赣南脐橙品牌保护工作，对加工、储藏、经营等环节的果品质量进行监督检查，规范和维护市场秩序。
分句明示机构与承办事项
-/
def check_b5b0f644db03_5 : Rule :=
  ⟨"市、县（市、区）市场监督管理部门", "负责赣南脐橙品牌保护工作，对加工、储藏、经营等环节的果品质量进行监督检查，规范和维护市场秩序", .responsible⟩
theorem rule_b5b0f644db03_5 (e : Evidence) :
    review check_b5b0f644db03_5 e = finding check_b5b0f644db03_5.role true ↔ e.sameCase = true ∧
    e.identity check_b5b0f644db03_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b5b0f644db03_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b5b0f644db03_5.office check_b5b0f644db03_5.remit = .yes :=
  seen_iff check_b5b0f644db03_5 e
example : tests check_b5b0f644db03_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
