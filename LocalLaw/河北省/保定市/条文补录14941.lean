import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第六条（节选）　管委会在其管理区域内承担市人民政府依法赋予的规划、教育、文化、科技、财政、土地、生态环境、人力资源和社会保障、市场监管、城市管理等经济和社会事务管理权限，承担相应的法律责任。
明示公共机构与工作事项核对
-/
def check_06886133f445_6 : Rule :=
  ⟨"管委会在其管理区域内承担市人民政府", "依法赋予的规划、教育、文化、科技、财政、土地、生态环境、人力资源和社会保障、市场监管、城市管理等经济和社会事务管理权限，承担相应的法律责任", .responsible⟩
theorem rule_06886133f445_6 (e : Evidence) :
    review check_06886133f445_6 e = finding check_06886133f445_6.role true ↔ e.sameCase = true ∧
    e.identity check_06886133f445_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_06886133f445_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_06886133f445_6.office check_06886133f445_6.remit = .yes :=
  seen_iff check_06886133f445_6 e
example : tests check_06886133f445_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
