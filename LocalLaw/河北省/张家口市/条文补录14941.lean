import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《张家口市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8b993530e7
原文节选
第七条（节选）　教育、文化广电旅游、体育、交通、市场监督管理、公安、民政、城市管理综合执法等相关行政部门按照各自职责，对本行业或者领域内的控制吸烟工作进行监督管理，制定管理制度，组织监督检查。
明示公共机构与工作事项核对
-/
def check_f76cb9b8cb10_7 : Rule :=
  ⟨"教育、文化广电旅游、体育、交通、市场监督管理、公安、民政、城市管理综合执法等相关行政部门", "按照各自职责，对本行业或者领域内的控制吸烟工作进行监督管理，制定管理制度，组织监督检查", .responsible⟩
theorem rule_f76cb9b8cb10_7 (e : Evidence) :
    review check_f76cb9b8cb10_7 e = finding check_f76cb9b8cb10_7.role true ↔ e.sameCase = true ∧
    e.identity check_f76cb9b8cb10_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f76cb9b8cb10_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f76cb9b8cb10_7.office check_f76cb9b8cb10_7.remit = .yes :=
  seen_iff check_f76cb9b8cb10_7 e
example : tests check_f76cb9b8cb10_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
