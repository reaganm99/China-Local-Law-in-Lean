import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第五条（节选）　县级以上人民政府卫生健康部门具体负责统筹协调本行政区域医疗卫生与健康促进工作。
同一办理主体的机构身份与职责记录
-/
def check_d03b0556b916_5 : Rule :=
  ⟨"县级以上人民政府卫生健康部门", "统筹协调本行政区域医疗卫生与健康促进工作", .responsible⟩
theorem rule_d03b0556b916_5 (e : Evidence) :
    review check_d03b0556b916_5 e = finding check_d03b0556b916_5.role true ↔ e.sameCase = true ∧
    e.identity check_d03b0556b916_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d03b0556b916_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d03b0556b916_5.office check_d03b0556b916_5.remit = .yes :=
  seen_iff check_d03b0556b916_5 e
example : tests check_d03b0556b916_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
