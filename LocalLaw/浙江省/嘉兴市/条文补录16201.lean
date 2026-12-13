import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《嘉兴市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d00b84d7c
原文节选
第二十一条（节选）　街道办事处承担本辖区内的秸秆露天禁烧和综合利用工作。
分句明示机构与承办事项
-/
def check_29dd184984ab_21 : Rule :=
  ⟨"街道办事处", "承担本辖区内的秸秆露天禁烧和综合利用工作", .responsible⟩
theorem rule_29dd184984ab_21 (e : Evidence) :
    review check_29dd184984ab_21 e = finding check_29dd184984ab_21.role true ↔ e.sameCase = true ∧
    e.identity check_29dd184984ab_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_29dd184984ab_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_29dd184984ab_21.office check_29dd184984ab_21.remit = .yes :=
  seen_iff check_29dd184984ab_21 e
example : tests check_29dd184984ab_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
