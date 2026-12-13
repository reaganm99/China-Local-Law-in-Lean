import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《漯河市沙澧河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
原文节选
第五条（节选）　民族宗教、公安、自然资源和规划、生态环境、住房城乡建设、城市管理、交通运输、水行政、农业农村、文化广电和旅游、应急管理、市场监管等部门按照各自职责，负责风景区的有关监督管理工作。
分句明示机构与承办事项
-/
def check_0db1a9cfba58_5 : Rule :=
  ⟨"民族宗教、公安、自然资源和规划、生态环境、住房城乡建设、城市管理、交通运输、水行政、农业农村、文化广电和旅游、应急管理、市场监管等部门", "按照各自职责，负责风景区的有关监督管理工作", .responsible⟩
theorem rule_0db1a9cfba58_5 (e : Evidence) :
    review check_0db1a9cfba58_5 e = finding check_0db1a9cfba58_5.role true ↔ e.sameCase = true ∧
    e.identity check_0db1a9cfba58_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0db1a9cfba58_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0db1a9cfba58_5.office check_0db1a9cfba58_5.remit = .yes :=
  seen_iff check_0db1a9cfba58_5 e
example : tests check_0db1a9cfba58_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
