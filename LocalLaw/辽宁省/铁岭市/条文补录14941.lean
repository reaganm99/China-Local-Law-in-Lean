import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《铁岭市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba853dcca109a
原文节选
第十八条（节选）　市、县（市、区）人民政府根据《中华人民共和国突发事件应对法》等法律、法规的有关规定，依法采取应急处置措施。
明示公共机构与工作事项核对
-/
def check_fb081004fcea_18 : Rule :=
  ⟨"市、县（市、区）人民政府", "根据《中华人民共和国突发事件应对法》等法律、法规的有关规定，依法采取应急处置措施", .responsible⟩
theorem rule_fb081004fcea_18 (e : Evidence) :
    review check_fb081004fcea_18 e = finding check_fb081004fcea_18.role true ↔ e.sameCase = true ∧
    e.identity check_fb081004fcea_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fb081004fcea_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fb081004fcea_18.office check_fb081004fcea_18.remit = .yes :=
  seen_iff check_fb081004fcea_18 e
example : tests check_fb081004fcea_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
