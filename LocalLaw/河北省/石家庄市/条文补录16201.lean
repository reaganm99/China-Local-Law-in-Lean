import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第十三条（节选）　县级以上人民政府水行政主管部门会同有关部门，依据批准的水量分配方案和年度预测来水量，制定年度水量分配方案和调度计划。
分句明示机构与承办事项
-/
def check_c434f227a4e4_13 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "会同有关部门，依据批准的水量分配方案和年度预测来水量，制定年度水量分配方案和调度计划", .responsible⟩
theorem rule_c434f227a4e4_13 (e : Evidence) :
    review check_c434f227a4e4_13 e = finding check_c434f227a4e4_13.role true ↔ e.sameCase = true ∧
    e.identity check_c434f227a4e4_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c434f227a4e4_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c434f227a4e4_13.office check_c434f227a4e4_13.remit = .yes :=
  seen_iff check_c434f227a4e4_13 e
example : tests check_c434f227a4e4_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
