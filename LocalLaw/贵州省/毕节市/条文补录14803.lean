import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《毕节市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8714448c5b64
原文节选
第二十七条（节选）　司法行政部门应当建立健全涉企行政执法监督会商机制，组织开展行政执法监督，及时纠正不当或违法行政执法行为。
机构身份与应办事项记录
-/
def check_ec73b1adfc24_27 : Rule :=
  ⟨"司法行政部门", "建立健全涉企行政执法监督会商机制，组织开展行政执法监督，及时纠正不当或违法行政执法行为", .duty⟩
theorem rule_ec73b1adfc24_27 (e : Evidence) :
    review check_ec73b1adfc24_27 e = finding check_ec73b1adfc24_27.role true ↔ e.sameCase = true ∧
    e.identity check_ec73b1adfc24_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ec73b1adfc24_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ec73b1adfc24_27.office check_ec73b1adfc24_27.remit = .yes :=
  seen_iff check_ec73b1adfc24_27 e
example : tests check_ec73b1adfc24_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
