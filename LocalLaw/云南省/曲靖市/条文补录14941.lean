import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第六十条（节选）　市人大常委会行使地方性法规的解释权。
明示公共机构与工作事项核对
-/
def check_79d7e9ae22cb_60 : Rule :=
  ⟨"市人大常委会", "行使地方性法规的解释权", .responsible⟩
theorem rule_79d7e9ae22cb_60 (e : Evidence) :
    review check_79d7e9ae22cb_60 e = finding check_79d7e9ae22cb_60.role true ↔ e.sameCase = true ∧
    e.identity check_79d7e9ae22cb_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_79d7e9ae22cb_60.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_79d7e9ae22cb_60.office check_79d7e9ae22cb_60.remit = .yes :=
  seen_iff check_79d7e9ae22cb_60 e
example : tests check_79d7e9ae22cb_60 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
