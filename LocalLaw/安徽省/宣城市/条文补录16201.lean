import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宣城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a35315953e7
原文节选
第六条（节选）　城市管理部门负责监督、管理犬只收留场所，捕捉流浪犬；
分句明示机构与承办事项
-/
def check_0785eb40962d_6 : Rule :=
  ⟨"城市管理部门", "负责监督、管理犬只收留场所，捕捉流浪犬", .responsible⟩
theorem rule_0785eb40962d_6 (e : Evidence) :
    review check_0785eb40962d_6 e = finding check_0785eb40962d_6.role true ↔ e.sameCase = true ∧
    e.identity check_0785eb40962d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0785eb40962d_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0785eb40962d_6.office check_0785eb40962d_6.remit = .yes :=
  seen_iff check_0785eb40962d_6 e
example : tests check_0785eb40962d_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
