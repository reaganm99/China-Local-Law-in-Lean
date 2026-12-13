import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第十二条（节选）　县级以上各级各类档案馆负责收集、整理、保管和提供利用各自分管范围内的档案。
同一办理主体的机构身份与职责记录
-/
def check_d499ecdbddb1_12 : Rule :=
  ⟨"县级以上各级各类档案馆", "收集、整理、保管和提供利用各自分管范围内的档案", .responsible⟩
theorem rule_d499ecdbddb1_12 (e : Evidence) :
    review check_d499ecdbddb1_12 e = finding check_d499ecdbddb1_12.role true ↔ e.sameCase = true ∧
    e.identity check_d499ecdbddb1_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d499ecdbddb1_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d499ecdbddb1_12.office check_d499ecdbddb1_12.remit = .yes :=
  seen_iff check_d499ecdbddb1_12 e
example : tests check_d499ecdbddb1_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
