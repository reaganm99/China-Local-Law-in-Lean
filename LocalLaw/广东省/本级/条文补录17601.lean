import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第三十七条（节选）　县级以上人民政府统一负责旅游安全工作，建立健全旅游安全工作责任制，旅游、安全监管、公安、自然资源、住房城乡建设、交通运输、卫生健康、市场监督管理、体育、气象等有关主管部门依法履行旅游安全监管职责。
同一办理主体的机构身份与职责记录
-/
def check_42272f657f0e_37 : Rule :=
  ⟨"县级以上人民政府", "旅游安全工作，建立健全旅游安全工作责任制，旅游、安全监管、公安、自然资源、住房城乡建设、交通运输、卫生健康、市场监督管理、体育、气象等有关主管部门依法履行旅游安全监管职责", .responsible⟩
theorem rule_42272f657f0e_37 (e : Evidence) :
    review check_42272f657f0e_37 e = finding check_42272f657f0e_37.role true ↔ e.sameCase = true ∧
    e.identity check_42272f657f0e_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_42272f657f0e_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_42272f657f0e_37.office check_42272f657f0e_37.remit = .yes :=
  seen_iff check_42272f657f0e_37 e
example : tests check_42272f657f0e_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
