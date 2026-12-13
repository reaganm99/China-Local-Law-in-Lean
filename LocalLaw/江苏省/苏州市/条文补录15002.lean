import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《苏州市阳澄湖水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
原文节选
第三十一条（节选）　相关政府根据阳澄湖水源水质保护的需要，在保护区内采取工程措施或者建造湿地、水源涵养林等生态保护措施，提升保护区生态系统多样性、稳定性、持续性，维护保护区生态安全。
明示公共机构与工作事项核对
-/
def check_82c769c05924_31 : Rule :=
  ⟨"相关政府", "根据阳澄湖水源水质保护的需要，在保护区内采取工程措施或者建造湿地、水源涵养林等生态保护措施，提升保护区生态系统多样性、稳定性、持续性，维护保护区生态安全", .responsible⟩
theorem rule_82c769c05924_31 (e : Evidence) :
    review check_82c769c05924_31 e = finding check_82c769c05924_31.role true ↔ e.sameCase = true ∧
    e.identity check_82c769c05924_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_82c769c05924_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_82c769c05924_31.office check_82c769c05924_31.remit = .yes :=
  seen_iff check_82c769c05924_31 e
example : tests check_82c769c05924_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
