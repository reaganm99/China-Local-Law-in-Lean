import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第四条（节选）　应急管理部门负责组织、协调、监督、指导暴雨灾害应急处置工作，组织核查灾情，发布灾情及救灾工作情况，组织、协调灾害救助工作。
明示公共机构与工作事项核对
-/
def check_a3bfdf7b4694_4 : Rule :=
  ⟨"应急管理部门", "负责组织、协调、监督、指导暴雨灾害应急处置工作，组织核查灾情，发布灾情及救灾工作情况，组织、协调灾害救助工作", .responsible⟩
theorem rule_a3bfdf7b4694_4 (e : Evidence) :
    review check_a3bfdf7b4694_4 e = finding check_a3bfdf7b4694_4.role true ↔ e.sameCase = true ∧
    e.identity check_a3bfdf7b4694_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a3bfdf7b4694_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a3bfdf7b4694_4.office check_a3bfdf7b4694_4.remit = .yes :=
  seen_iff check_a3bfdf7b4694_4 e
example : tests check_a3bfdf7b4694_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文节选
第十条（节选）　市生态环境主管部门依据法律法规的规定和有关技术规范，编制、修订石材生产加工产业污染防治技术指引，并向社会公布。
明示公共机构与工作事项核对
-/
def check_4f588c050059_10 : Rule :=
  ⟨"市生态环境主管部门", "依据法律法规的规定和有关技术规范，编制、修订石材生产加工产业污染防治技术指引，并向社会公布", .responsible⟩
theorem rule_4f588c050059_10 (e : Evidence) :
    review check_4f588c050059_10 e = finding check_4f588c050059_10.role true ↔ e.sameCase = true ∧
    e.identity check_4f588c050059_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4f588c050059_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4f588c050059_10.office check_4f588c050059_10.remit = .yes :=
  seen_iff check_4f588c050059_10 e
example : tests check_4f588c050059_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
