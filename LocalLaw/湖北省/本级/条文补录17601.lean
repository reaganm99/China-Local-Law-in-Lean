import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第十三条（节选）　其下设的办事机构，负责处理省全面深化改革领导机构日常工作。
同一办理主体的机构身份与职责记录
-/
def check_48e33b1633c8_13 : Rule :=
  ⟨"其下设的办事机构", "处理省全面深化改革领导机构日常工作", .responsible⟩
theorem rule_48e33b1633c8_13 (e : Evidence) :
    review check_48e33b1633c8_13 e = finding check_48e33b1633c8_13.role true ↔ e.sameCase = true ∧
    e.identity check_48e33b1633c8_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_48e33b1633c8_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_48e33b1633c8_13.office check_48e33b1633c8_13.remit = .yes :=
  seen_iff check_48e33b1633c8_13 e
example : tests check_48e33b1633c8_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
