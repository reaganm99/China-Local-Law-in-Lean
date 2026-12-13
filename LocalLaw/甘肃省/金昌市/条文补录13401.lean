import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第二十七条（节选）　乡（镇）人民政府或者街道办事处负责组建物业管理委员会。
机构身份与职责记录
-/
def check_376494846322_27 : Rule :=
  ⟨"乡（镇）人民政府或者街道办事处", "组建物业管理委员会", .responsible⟩
theorem rule_376494846322_27 (e : Evidence) :
    review check_376494846322_27 e = finding check_376494846322_27.role true ↔ e.sameCase = true ∧
    e.identity check_376494846322_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_376494846322_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_376494846322_27.office check_376494846322_27.remit = .yes :=
  seen_iff check_376494846322_27 e
example : tests check_376494846322_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
