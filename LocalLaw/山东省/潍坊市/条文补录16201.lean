import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第七条（节选）　生态环境主管部门负责海岸带范围内的建设项目环境保护，规范入海排污口设置，防治海岸带污染，水功能区划分与监管，以及其他与海岸带保护有关的法定职责。
分句明示机构与承办事项
-/
def check_52b38420a9d9_7 : Rule :=
  ⟨"生态环境主管部门", "负责海岸带范围内的建设项目环境保护，规范入海排污口设置，防治海岸带污染，水功能区划分与监管，以及其他与海岸带保护有关的法定职责", .responsible⟩
theorem rule_52b38420a9d9_7 (e : Evidence) :
    review check_52b38420a9d9_7 e = finding check_52b38420a9d9_7.role true ↔ e.sameCase = true ∧
    e.identity check_52b38420a9d9_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_52b38420a9d9_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_52b38420a9d9_7.office check_52b38420a9d9_7.remit = .yes :=
  seen_iff check_52b38420a9d9_7 e
example : tests check_52b38420a9d9_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第二十八条（节选）　建设单位依法对建设工程消防设计、施工质量负首要责任。
分句明示机构与承办事项
-/
def check_7e65bc0b89c6_28 : Rule :=
  ⟨"建设单位", "依法对建设工程消防设计、施工质量负首要责任", .responsible⟩
theorem rule_7e65bc0b89c6_28 (e : Evidence) :
    review check_7e65bc0b89c6_28 e = finding check_7e65bc0b89c6_28.role true ↔ e.sameCase = true ∧
    e.identity check_7e65bc0b89c6_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7e65bc0b89c6_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7e65bc0b89c6_28.office check_7e65bc0b89c6_28.remit = .yes :=
  seen_iff check_7e65bc0b89c6_28 e
example : tests check_7e65bc0b89c6_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
