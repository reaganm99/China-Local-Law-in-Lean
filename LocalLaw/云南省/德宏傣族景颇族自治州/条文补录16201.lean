import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《德宏傣族景颇族自治州野生鸟类保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec5b24a530a54
原文节选
第七条（节选）　公安、自然资源和规划、生态环境、交通运输、农业农村、水利、市场监管、邮政管理、海关等部门按照各自职责，协同做好野生鸟类保护相关工作。
分句明示机构与承办事项
-/
def check_5ae52315fb27_7 : Rule :=
  ⟨"公安、自然资源和规划、生态环境、交通运输、农业农村、水利、市场监管、邮政管理、海关等部门", "按照各自职责，协同做好野生鸟类保护相关工作", .responsible⟩
theorem rule_5ae52315fb27_7 (e : Evidence) :
    review check_5ae52315fb27_7 e = finding check_5ae52315fb27_7.role true ↔ e.sameCase = true ∧
    e.identity check_5ae52315fb27_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5ae52315fb27_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5ae52315fb27_7.office check_5ae52315fb27_7.remit = .yes :=
  seen_iff check_5ae52315fb27_7 e
example : tests check_5ae52315fb27_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
