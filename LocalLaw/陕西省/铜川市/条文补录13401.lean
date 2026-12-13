import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《铜川市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处负责河道的日常管护和巡查检查，制止和协助查处涉及河道的违法行为，并接受县（区）水行政主管部门的业务指导和监督。
机构身份与职责记录
-/
def check_a8855950f0cf_4 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "河道的日常管护和巡查检查，制止和协助查处涉及河道的违法行为，并接受县（区）水行政主管部门的业务指导和监督", .responsible⟩
theorem rule_a8855950f0cf_4 (e : Evidence) :
    review check_a8855950f0cf_4 e = finding check_a8855950f0cf_4.role true ↔ e.sameCase = true ∧
    e.identity check_a8855950f0cf_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a8855950f0cf_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a8855950f0cf_4.office check_a8855950f0cf_4.remit = .yes :=
  seen_iff check_a8855950f0cf_4 e
example : tests check_a8855950f0cf_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《铜川市野生鸟类保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28e6bb120221
原文节选
第五条（节选）　市、县（区）人民政府可以将朱鹮、黑鹳等国家重点保护野生鸟类主要栖息地划定为野生鸟类保护小区，设置保护标志或者标牌，公示保护范围、物种、级别和保护措施。
机构身份与可选事项记录
-/
def check_032095b10e67_5 : Rule :=
  ⟨"市、县（区）人民政府", "将朱鹮、黑鹳等国家重点保护野生鸟类主要栖息地划定为野生鸟类保护小区，设置保护标志或者标牌，公示保护范围、物种、级别和保护措施", .permission⟩
theorem rule_032095b10e67_5 (e : Evidence) :
    review check_032095b10e67_5 e = finding check_032095b10e67_5.role true ↔ e.sameCase = true ∧
    e.identity check_032095b10e67_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_032095b10e67_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_032095b10e67_5.office check_032095b10e67_5.remit = .yes :=
  seen_iff check_032095b10e67_5 e
example : tests check_032095b10e67_5 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
