import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第五条（节选）　常务委员会审议议案、作出决定，实行民主集中制的原则，充分发扬民主，依法集体行使职权。
明示公共机构与工作事项核对
-/
def check_5c7e6830570b_5 : Rule :=
  ⟨"常务委员会", "审议议案、作出决定，实行民主集中制的原则，充分发扬民主，依法集体行使职权", .responsible⟩
theorem rule_5c7e6830570b_5 (e : Evidence) :
    review check_5c7e6830570b_5 e = finding check_5c7e6830570b_5.role true ↔ e.sameCase = true ∧
    e.identity check_5c7e6830570b_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c7e6830570b_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c7e6830570b_5.office check_5c7e6830570b_5.remit = .yes :=
  seen_iff check_5c7e6830570b_5 e
example : tests check_5c7e6830570b_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
