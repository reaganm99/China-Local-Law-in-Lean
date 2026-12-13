import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第四条（节选）　市城乡规划、公安、工商、价格、旅游等行政管理部门按照各自职责，做好公共汽车电车客运管理工作。
明示公共机构与工作事项核对
-/
def check_abe2e8cb0423_4 : Rule :=
  ⟨"市城乡规划、公安、工商、价格、旅游等行政管理部门", "按照各自职责，做好公共汽车电车客运管理工作", .responsible⟩
theorem rule_abe2e8cb0423_4 (e : Evidence) :
    review check_abe2e8cb0423_4 e = finding check_abe2e8cb0423_4.role true ↔ e.sameCase = true ∧
    e.identity check_abe2e8cb0423_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_abe2e8cb0423_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_abe2e8cb0423_4.office check_abe2e8cb0423_4.remit = .yes :=
  seen_iff check_abe2e8cb0423_4 e
example : tests check_abe2e8cb0423_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《南昌市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b11205c25
原文节选
第六条（节选）　有关部门在各自的职责范围内，依照本条例和其他相关法律、法规的规定做好消防工作。
明示公共机构与工作事项核对
-/
def check_41fd782ea5b0_6 : Rule :=
  ⟨"有关部门", "在各自的职责范围内，依照本条例和其他相关法律、法规的规定做好消防工作", .responsible⟩
theorem rule_41fd782ea5b0_6 (e : Evidence) :
    review check_41fd782ea5b0_6 e = finding check_41fd782ea5b0_6.role true ↔ e.sameCase = true ∧
    e.identity check_41fd782ea5b0_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_41fd782ea5b0_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_41fd782ea5b0_6.office check_41fd782ea5b0_6.remit = .yes :=
  seen_iff check_41fd782ea5b0_6 e
example : tests check_41fd782ea5b0_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
