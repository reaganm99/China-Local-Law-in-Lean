import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第四条（节选）　市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和本省省级地方性法规相抵触的前提下，制定城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面事项的地方性法规。
明示公共机构与工作事项核对
-/
def check_212ad163d4c3_4 : Rule :=
  ⟨"市人民代表大会及其常务委员会", "根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和本省省级地方性法规相抵触的前提下，制定城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面事项的地方性法规", .responsible⟩
theorem rule_212ad163d4c3_4 (e : Evidence) :
    review check_212ad163d4c3_4 e = finding check_212ad163d4c3_4.role true ↔ e.sameCase = true ∧
    e.identity check_212ad163d4c3_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_212ad163d4c3_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_212ad163d4c3_4.office check_212ad163d4c3_4.remit = .yes :=
  seen_iff check_212ad163d4c3_4 e
example : tests check_212ad163d4c3_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
