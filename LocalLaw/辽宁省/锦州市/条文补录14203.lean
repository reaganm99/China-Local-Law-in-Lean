import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《锦州市违法建设治理规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36578a3635a7
原文节选
第九条（节选）　市人民政府可以根据本规定制定实施办法。
机构身份与可选事项记录
-/
def check_51c1307cb046_9 : Rule :=
  ⟨"市人民政府", "根据本规定制定实施办法", .permission⟩
theorem rule_51c1307cb046_9 (e : Evidence) :
    review check_51c1307cb046_9 e = finding check_51c1307cb046_9.role true ↔ e.sameCase = true ∧
    e.identity check_51c1307cb046_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_51c1307cb046_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_51c1307cb046_9.office check_51c1307cb046_9.remit = .yes :=
  seen_iff check_51c1307cb046_9 e
example : tests check_51c1307cb046_9 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
