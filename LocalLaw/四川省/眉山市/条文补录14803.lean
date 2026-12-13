import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第四十八条（节选）　价格行政主管部门应当经过成本核算、听证、社会稳定风险评估等法定程序，科学合理制定收费标准，报请同级人民政府批准后公布实施。
机构身份与应办事项记录
-/
def check_97d3876da6a5_48 : Rule :=
  ⟨"价格行政主管部门", "经过成本核算、听证、社会稳定风险评估等法定程序，科学合理制定收费标准，报请同级人民政府批准后公布实施", .duty⟩
theorem rule_97d3876da6a5_48 (e : Evidence) :
    review check_97d3876da6a5_48 e = finding check_97d3876da6a5_48.role true ↔ e.sameCase = true ∧
    e.identity check_97d3876da6a5_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_97d3876da6a5_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_97d3876da6a5_48.office check_97d3876da6a5_48.remit = .yes :=
  seen_iff check_97d3876da6a5_48 e
example : tests check_97d3876da6a5_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
