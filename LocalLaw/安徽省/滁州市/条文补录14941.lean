import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文节选
第三十一条（节选）　市、县（市、区）人民政府推动落实能源安全、生产安全、生态安全的各项要求，保障光伏及配套产业的健康发展。
明示公共机构与工作事项核对
-/
def check_b70f48f99b83_31 : Rule :=
  ⟨"市、县（市、区）人民政府", "推动落实能源安全、生产安全、生态安全的各项要求，保障光伏及配套产业的健康发展", .responsible⟩
theorem rule_b70f48f99b83_31 (e : Evidence) :
    review check_b70f48f99b83_31 e = finding check_b70f48f99b83_31.role true ↔ e.sameCase = true ∧
    e.identity check_b70f48f99b83_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b70f48f99b83_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b70f48f99b83_31.office check_b70f48f99b83_31.remit = .yes :=
  seen_iff check_b70f48f99b83_31 e
example : tests check_b70f48f99b83_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
