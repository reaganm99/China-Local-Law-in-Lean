import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第六条（节选）　市及县（市）自然资源主管部门负责海洋生态修复、海洋自然保护区、海洋特别保护区以及海岸带的保护和监督管理。
分句明示机构与承办事项
-/
def check_5dad91f0e2d5_6 : Rule :=
  ⟨"市及县（市）自然资源主管部门", "负责海洋生态修复、海洋自然保护区、海洋特别保护区以及海岸带的保护和监督管理", .responsible⟩
theorem rule_5dad91f0e2d5_6 (e : Evidence) :
    review check_5dad91f0e2d5_6 e = finding check_5dad91f0e2d5_6.role true ↔ e.sameCase = true ∧
    e.identity check_5dad91f0e2d5_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5dad91f0e2d5_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5dad91f0e2d5_6.office check_5dad91f0e2d5_6.remit = .yes :=
  seen_iff check_5dad91f0e2d5_6 e
example : tests check_5dad91f0e2d5_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
