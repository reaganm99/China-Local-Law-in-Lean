import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文节选
第二十四条（节选）　公安机关负责建立水源交通管制制度和风险源管理制度，实行交通管控；
分句明示机构与承办事项
-/
def check_ddc9b75de941_24 : Rule :=
  ⟨"公安机关", "负责建立水源交通管制制度和风险源管理制度，实行交通管控", .responsible⟩
theorem rule_ddc9b75de941_24 (e : Evidence) :
    review check_ddc9b75de941_24 e = finding check_ddc9b75de941_24.role true ↔ e.sameCase = true ∧
    e.identity check_ddc9b75de941_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ddc9b75de941_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ddc9b75de941_24.office check_ddc9b75de941_24.remit = .yes :=
  seen_iff check_ddc9b75de941_24 e
example : tests check_ddc9b75de941_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
