import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《河池市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14
原文节选
第二十三条（节选）　违法建设处置部门或者乡（镇）人民政府应当将违法建设不能实施拆除的认定向社会公示，并按照有关规定进行报备。
机构身份与应办事项记录
-/
def check_1160d2022599_23 : Rule :=
  ⟨"违法建设处置部门或者乡（镇）人民政府", "将违法建设不能实施拆除的认定向社会公示，并按照有关规定进行报备", .duty⟩
theorem rule_1160d2022599_23 (e : Evidence) :
    review check_1160d2022599_23 e = finding check_1160d2022599_23.role true ↔ e.sameCase = true ∧
    e.identity check_1160d2022599_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1160d2022599_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1160d2022599_23.office check_1160d2022599_23.remit = .yes :=
  seen_iff check_1160d2022599_23 e
example : tests check_1160d2022599_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
