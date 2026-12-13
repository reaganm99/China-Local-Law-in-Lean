import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第五条（节选）　街道办事处、乡镇人民政府负责组织、指导本辖区业主大会成立和业主委员会选举、换届工作，监督业主大会和业主委员会依法履行职责。
机构身份与职责记录
-/
def check_5a700e25ed78_5 : Rule :=
  ⟨"街道办事处、乡镇人民政府", "组织、指导本辖区业主大会成立和业主委员会选举、换届工作，监督业主大会和业主委员会依法履行职责", .responsible⟩
theorem rule_5a700e25ed78_5 (e : Evidence) :
    review check_5a700e25ed78_5 e = finding check_5a700e25ed78_5.role true ↔ e.sameCase = true ∧
    e.identity check_5a700e25ed78_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5a700e25ed78_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5a700e25ed78_5.office check_5a700e25ed78_5.remit = .yes :=
  seen_iff check_5a700e25ed78_5 e
example : tests check_5a700e25ed78_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
