import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第三十四条（节选）　市、流域县（市）人民政府应当加强饮用水水源保护，保障饮用水安全。
机构身份与应办事项记录
-/
def check_4f9ed77475b2_34 : Rule :=
  ⟨"市、流域县（市）人民政府", "加强饮用水水源保护，保障饮用水安全", .duty⟩
theorem rule_4f9ed77475b2_34 (e : Evidence) :
    review check_4f9ed77475b2_34 e = finding check_4f9ed77475b2_34.role true ↔ e.sameCase = true ∧
    e.identity check_4f9ed77475b2_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4f9ed77475b2_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4f9ed77475b2_34.office check_4f9ed77475b2_34.remit = .yes :=
  seen_iff check_4f9ed77475b2_34 e
example : tests check_4f9ed77475b2_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
