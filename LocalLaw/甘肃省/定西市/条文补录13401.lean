import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《定西市马家窑辛店寺洼遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6854da724442
原文节选
第二十一条（节选）　临洮县人民政府可以在确保遗址安全的前提下，统筹马家窑遗址、辛店遗址和寺洼遗址及其周边相关旅游经营业态，按照统一规划、合理布局、完善设施的要求，依法合理适度进行文化旅游开发，建设文化旅游示范区，促进马家窑遗址、辛店遗址和寺洼遗址保护与文化旅游的融合协调发展。
机构身份与可选事项记录
-/
def check_d193f1f3c781_21 : Rule :=
  ⟨"临洮县人民政府", "在确保遗址安全的前提下，统筹马家窑遗址、辛店遗址和寺洼遗址及其周边相关旅游经营业态，按照统一规划、合理布局、完善设施的要求，依法合理适度进行文化旅游开发，建设文化旅游示范区，促进马家窑遗址、辛店遗址和寺洼遗址保护与文化旅游的融合协调发展", .permission⟩
theorem rule_d193f1f3c781_21 (e : Evidence) :
    review check_d193f1f3c781_21 e = finding check_d193f1f3c781_21.role true ↔ e.sameCase = true ∧
    e.identity check_d193f1f3c781_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d193f1f3c781_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d193f1f3c781_21.office check_d193f1f3c781_21.remit = .yes :=
  seen_iff check_d193f1f3c781_21 e
example : tests check_d193f1f3c781_21 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
