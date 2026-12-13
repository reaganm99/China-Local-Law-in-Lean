import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《阜新市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701847a169adb7aa5
原文节选
第六条（节选）　市发展改革、自然资源、住房城乡建设、文化旅游、文物、财政、国有资产、档案、教育、交通运输、环境卫生、公安、市场监管等部门依据各自职责做好工业遗产保护和利用工作。
分句明示机构与承办事项
-/
def check_4ce0517cf3b1_6 : Rule :=
  ⟨"市发展改革、自然资源、住房城乡建设、文化旅游、文物、财政、国有资产、档案、教育、交通运输、环境卫生、公安、市场监管等部门", "依据各自职责做好工业遗产保护和利用工作", .responsible⟩
theorem rule_4ce0517cf3b1_6 (e : Evidence) :
    review check_4ce0517cf3b1_6 e = finding check_4ce0517cf3b1_6.role true ↔ e.sameCase = true ∧
    e.identity check_4ce0517cf3b1_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4ce0517cf3b1_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4ce0517cf3b1_6.office check_4ce0517cf3b1_6.remit = .yes :=
  seen_iff check_4ce0517cf3b1_6 e
example : tests check_4ce0517cf3b1_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
