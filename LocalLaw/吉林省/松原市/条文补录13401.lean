import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《松原市农村道路交通安全治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145
原文节选
第八条（节选）　市、县（市、区）人民政府交通安全委员会及工作机构负责农村道路交通安全治理工作，建立联合执法工作机制。
机构身份与职责记录
-/
def check_76077ec60450_8 : Rule :=
  ⟨"市、县（市、区）人民政府交通安全委员会及工作机构", "农村道路交通安全治理工作，建立联合执法工作机制", .responsible⟩
theorem rule_76077ec60450_8 (e : Evidence) :
    review check_76077ec60450_8 e = finding check_76077ec60450_8.role true ↔ e.sameCase = true ∧
    e.identity check_76077ec60450_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_76077ec60450_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_76077ec60450_8.office check_76077ec60450_8.remit = .yes :=
  seen_iff check_76077ec60450_8 e
example : tests check_76077ec60450_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
