import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《杭州市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8
原文节选
第九条（节选）　市急救中心负责全市院前医疗急救的统一组织、指挥、调度工作。
同一办理主体的机构身份与职责记录
-/
def check_599f0ad5879f_9 : Rule :=
  ⟨"市急救中心", "全市院前医疗急救的统一组织、指挥、调度工作", .responsible⟩
theorem rule_599f0ad5879f_9 (e : Evidence) :
    review check_599f0ad5879f_9 e = finding check_599f0ad5879f_9.role true ↔ e.sameCase = true ∧
    e.identity check_599f0ad5879f_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_599f0ad5879f_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_599f0ad5879f_9.office check_599f0ad5879f_9.remit = .yes :=
  seen_iff check_599f0ad5879f_9 e
example : tests check_599f0ad5879f_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
